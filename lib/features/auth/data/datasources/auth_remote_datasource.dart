import 'package:dio/dio.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:pisa/core/config/app_env.dart';
import 'package:pisa/core/error/exceptions.dart';
import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/features/auth/data/models/user_model.dart';

class AuthRemoteDataSource {
  final ApiClient _api;
  bool _googleInitialized = false;

  AuthRemoteDataSource({ApiClient? api}) : _api = api ?? ApiClient.instance;

  Future<void> _ensureGoogleInitialized() async {
    if (_googleInitialized) return;
    await GoogleSignIn.instance.initialize(
      clientId: AppEnv.googleAndroidClientId.isEmpty
          ? null
          : AppEnv.googleAndroidClientId,
      serverClientId: AppEnv.googleServerClientId.isEmpty
          ? null
          : AppEnv.googleServerClientId,
    );
    _googleInitialized = true;
  }

  ({UserModel user, String token}) _parseAuthPayload(
    dynamic body, {
    required String fallbackError,
  }) {
    if (body is Map<String, dynamic> && body['data'] is Map<String, dynamic>) {
      final payload = body['data'] as Map<String, dynamic>;
      final token = payload['token']?.toString() ?? '';
      final userJson = payload['user'];
      if (token.isNotEmpty && userJson is Map<String, dynamic>) {
        return (user: UserModel.fromJson(userJson), token: token);
      }
    }
    throw ServerException(
      body is Map ? (body['message']?.toString() ?? fallbackError) : fallbackError,
    );
  }

  String _extractDioError(DioException e, String fallback) {
    final data = e.response?.data;
    if (data is Map && data['message'] != null) {
      return data['message'].toString();
    }
    return e.message ?? fallback;
  }

  Future<({UserModel user, String token})> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _api.dio.post(
        '/v1/auth/login',
        data: {'email': email, 'password': password},
      );

      final result = _parseAuthPayload(
        response.data,
        fallbackError: 'Login failed',
      );
      await _api.saveToken(result.token);
      return result;
    } on DioException catch (e) {
      throw ServerException(
        _extractDioError(e, 'Invalid email or password'),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<({UserModel user, String token})> loginWithGoogle() async {
    try {
      await _ensureGoogleInitialized();
      final googleAccount = await GoogleSignIn.instance.authenticate(
        scopeHint: const ['email'],
      );
      final idToken = googleAccount.authentication.idToken;
      final clientAuth = await googleAccount.authorizationClient
          .authorizeScopes(const ['email']);

      final displayName = (googleAccount.displayName ?? '').trim();
      final parts = displayName.isEmpty ? const <String>[] : displayName.split(RegExp(r'\s+'));
      final firstName = parts.isNotEmpty ? parts.first : '';
      final lastName = parts.length > 1 ? parts.sublist(1).join(' ') : '';

      final response = await _api.dio.post(
        '/v1/auth/oauth/google',
        data: {
          'id_token': idToken,
          'access_token': clientAuth.accessToken,
          'email': googleAccount.email,
          if (firstName.isNotEmpty) 'first_name': firstName,
          if (lastName.isNotEmpty) 'last_name': lastName,
        },
      );

      final result = _parseAuthPayload(
        response.data,
        fallbackError: 'Failed to sign in with Google',
      );
      await _api.saveToken(result.token);
      return result;
    } on DioException catch (e) {
      throw ServerException(
        _extractDioError(e, 'Google sign-in failed'),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<({UserModel user, String token})> loginWithFacebook() async {
    try {
      final result = await FacebookAuth.instance.login();
      if (result.status != LoginStatus.success || result.accessToken == null) {
        throw const ServerException('Facebook sign-in was cancelled');
      }

      final response = await _api.dio.post(
        '/v1/auth/oauth/facebook',
        data: {'access_token': result.accessToken!.tokenString},
      );

      final parsed = _parseAuthPayload(
        response.data,
        fallbackError: 'Failed to sign in with Facebook',
      );
      await _api.saveToken(parsed.token);
      return parsed;
    } on DioException catch (e) {
      throw ServerException(
        _extractDioError(e, 'Facebook sign-in failed'),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<UserModel> fetchUserProfile() async {
    final response = await _api.dio.get('/v1/profile');
    final body = response.data;
    if (body is Map<String, dynamic> && body['data'] is Map<String, dynamic>) {
      return UserModel.fromJson(body['data'] as Map<String, dynamic>);
    }
    throw const ServerException('Unable to load user profile');
  }

  Future<({String token, String message})> register({
    required String email,
    required String firstName,
    required String lastName,
    required String password,
    String? imagePath,
    String? imageFileName,
  }) async {
    try {
      final hasImage = imagePath != null && imagePath.isNotEmpty;
      final dynamic payload;
      if (hasImage) {
        payload = FormData.fromMap({
          'email': email,
          'first_name': firstName,
          'last_name': lastName,
          'password': password,
          'avatar': await MultipartFile.fromFile(
            imagePath,
            filename: imageFileName ?? 'avatar.jpg',
          ),
        });
      } else {
        payload = {
          'email': email,
          'first_name': firstName,
          'last_name': lastName,
          'password': password,
        };
      }

      final response = await _api.dio.post('/v1/auth/register', data: payload);
      final body = response.data;
      if ((response.statusCode == 200 || response.statusCode == 201) &&
          body is Map<String, dynamic> &&
          body['data'] is Map<String, dynamic>) {
        final data = body['data'] as Map<String, dynamic>;
        return (
          token: data['token']?.toString() ?? '',
          message: body['message']?.toString() ?? 'Registration successful',
        );
      }
      throw ServerException(
        body is Map ? (body['message']?.toString() ?? 'Registration failed') : 'Registration failed',
      );
    } on DioException catch (e) {
      throw ServerException(
        _extractDioError(e, 'Registration failed'),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<void> sendForgotPasswordOtp(String email, {bool isResend = false}) async {
    await _api.dio.post(
      '/v1/auth/otp/send',
      data: {'email': email, 'purpose': 'password_reset'},
    );
  }

  Future<void> resendRegisterOtp(String email) async {
    await _api.dio.post(
      '/v1/auth/otp/send',
      data: {'email': email, 'purpose': 'register'},
    );
  }

  Future<({UserModel user, String token})> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    try {
      final response = await _api.dio.post(
        '/v1/auth/otp/verify',
        data: {'email': email, 'otp_code': otpCode},
      );
      final result = _parseAuthPayload(
        response.data,
        fallbackError: 'Invalid OTP code',
      );
      await _api.saveToken(result.token);
      return result;
    } on DioException catch (e) {
      throw ServerException(
        _extractDioError(e, 'Invalid OTP code'),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<bool> cancelRegistration(String email) async {
    final response = await _api.dio.delete(
      '/v1/auth/registration',
      data: {'email': email},
    );
    final body = response.data;
    return body is Map &&
        body['data'] is Map &&
        body['data']['canceled'] == true;
  }

  Future<UserModel> updateProfile({
    String? firstName,
    String? lastName,
    String? password,
    String? imagePath,
    String? imageFileName,
  }) async {
    final fields = <String, dynamic>{
      if (firstName != null && firstName.isNotEmpty) 'first_name': firstName,
      if (lastName != null && lastName.isNotEmpty) 'last_name': lastName,
      if (password != null && password.isNotEmpty) 'password': password,
    };

    final dynamic payload;
    if (imagePath != null && imagePath.isNotEmpty) {
      fields['avatar'] = await MultipartFile.fromFile(
        imagePath,
        filename: imageFileName ?? 'avatar.jpg',
      );
      payload = FormData.fromMap(fields);
    } else {
      payload = fields;
    }

    final response = await _api.dio.patch('/v1/profile', data: payload);
    final body = response.data;
    if (response.statusCode == 200 &&
        body is Map<String, dynamic> &&
        body['data'] is Map<String, dynamic>) {
      return UserModel.fromJson(body['data'] as Map<String, dynamic>);
    }
    throw const ServerException('Failed to update profile');
  }

  Future<void> logout() async {
    try {
      if (_api.token.isNotEmpty) {
        await _api.dio.delete('/v1/auth/logout');
      }
    } catch (_) {}
  }

  Future<void> signOutSocialProviders() async {
    try {
      if (_googleInitialized) {
        await GoogleSignIn.instance.signOut();
      }
    } catch (_) {}
    try {
      await FacebookAuth.instance.logOut();
    } catch (_) {}
  }
}
