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

  Future<({UserModel user, String token})> loginWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _api.dio.post(
        '/auth/login',
        data: {'email': email, 'password': password},
      );

      final data = response.data;
      if (response.statusCode != 200 || data is! Map<String, dynamic>) {
        throw ServerException(
          data is Map ? (data['message']?.toString() ?? 'Login failed') : 'Login failed',
          statusCode: response.statusCode,
        );
      }

      final token = data['token']?.toString() ?? '';
      if (token.isNotEmpty) {
        await _api.saveToken(token);
      }

      final profileId = data['user_profile_id'];
      final user = await fetchUserProfile(int.parse('$profileId'));
      return (user: user, token: token);
    } on DioException catch (e) {
      final msg = e.response?.data is Map
          ? (e.response!.data['message']?.toString() ?? 'Invalid email or password')
          : 'Invalid email or password';
      throw ServerException(msg, statusCode: e.response?.statusCode);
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

      final response = await _api.dio.post(
        '/auth/google/callback',
        data: {
          'id_token': idToken,
          'access_token': clientAuth.accessToken,
        },
      );

      final data = response.data;
      if (response.statusCode != 200 ||
          data is! Map<String, dynamic> ||
          data['user_profile_id'] == null) {
        throw const ServerException('Failed to sign in with Google');
      }

      final token = data['token']?.toString() ?? '';
      await _api.saveToken(token);
      final user =
          await fetchUserProfile(int.parse('${data['user_profile_id']}'));
      return (user: user, token: token);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Google sign-in failed',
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
        '/auth/facebook/callback',
        data: {'access_token': result.accessToken!.tokenString},
      );

      final data = response.data;
      if (response.statusCode != 200 ||
          data is! Map<String, dynamic> ||
          data['user_profile_id'] == null) {
        throw const ServerException('Failed to sign in with Facebook');
      }

      final token = data['token']?.toString() ?? '';
      await _api.saveToken(token);
      final user =
          await fetchUserProfile(int.parse('${data['user_profile_id']}'));
      return (user: user, token: token);
    } on DioException catch (e) {
      throw ServerException(
        e.message ?? 'Facebook sign-in failed',
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<UserModel> fetchUserProfile(int profileId) async {
    final response = await _api.dio.get('/v1/user-profile/show/$profileId');
    final data = response.data;
    if (data is Map<String, dynamic>) {
      return UserModel.fromJson(data);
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
      final map = <String, dynamic>{
        'email': email,
        'first_name': firstName,
        'last_name': lastName,
        'password': password,
      };
      if (imagePath != null && imagePath.isNotEmpty) {
        map['user_profile_image'] = await MultipartFile.fromFile(
          imagePath,
          filename: imageFileName ?? 'avatar.jpg',
        );
      }

      final response = await _api.dio.post(
        '/auth/register',
        data: FormData.fromMap(map),
      );
      final data = response.data;
      if (data is Map<String, dynamic> && data['is_available'] == true) {
        await _api.dio.get(
          '/auth/RegisterVerifyOTP',
          queryParameters: {'email': email},
        );
        return (
          token: data['token']?.toString() ?? '',
          message: data['message']?.toString() ?? 'Registration successful',
        );
      }
      throw ServerException(
        data is Map ? (data['message']?.toString() ?? 'Registration failed') : 'Registration failed',
      );
    } on DioException catch (e) {
      throw ServerException(
        e.response?.data is Map
            ? (e.response!.data['message']?.toString() ?? 'Registration failed')
            : (e.message ?? 'Registration failed'),
        statusCode: e.response?.statusCode,
      );
    }
  }

  Future<void> sendForgotPasswordOtp(String email, {bool isResend = false}) async {
    await _api.dio.get(
      '/auth/forgotPassword',
      queryParameters: {
        'email': email,
        if (isResend) 'isResend': 'true',
      },
    );
  }

  Future<void> resendRegisterOtp(String email) async {
    await _api.dio.get(
      '/auth/RegisterVerifyOTP',
      queryParameters: {'email': email, 'isResend': 'true'},
    );
  }

  Future<UserModel> verifyOtp({
    required String email,
    required String otpCode,
  }) async {
    final response = await _api.dio.get(
      '/auth/verifyOTP',
      queryParameters: {'email': email, 'otp_code': otpCode},
    );
    final data = response.data;
    if (response.statusCode == 200 &&
        data is Map<String, dynamic> &&
        data['is_valid'] == true) {
      final token = data['token']?.toString();
      if (token != null && token.isNotEmpty) {
        await _api.saveToken(token);
      }
      return UserModel.fromJson(
        (data['user'] as Map<String, dynamic>?) ?? const {},
      );
    }
    throw const ServerException('Invalid OTP code');
  }

  Future<bool> cancelRegistration(String email) async {
    final response = await _api.dio.post(
      '/auth/cancelRegistration',
      data: {'email': email},
    );
    return response.data is Map && response.data['isCanceled'] == true;
  }

  Future<UserModel> updateProfile({
    required int profileId,
    String? firstName,
    String? lastName,
    String? password,
    String? imagePath,
    String? imageFileName,
  }) async {
    final map = <String, dynamic>{
      if (firstName != null && firstName.isNotEmpty) 'first_name': firstName,
      if (lastName != null && lastName.isNotEmpty) 'last_name': lastName,
      if (password != null && password.isNotEmpty) 'password': password,
    };

    if (imagePath != null && imagePath.isNotEmpty) {
      map['image_url'] = await MultipartFile.fromFile(
        imagePath,
        filename: imageFileName ?? 'avatar.jpg',
      );
    }

    final response = await _api.dio.post(
      '/v1/user-profile/update/$profileId',
      data: FormData.fromMap(map),
    );
    final data = response.data;
    if (response.statusCode == 200 && data is Map<String, dynamic>) {
      final userData = data['data'];
      if (userData is Map<String, dynamic>) {
        return UserModel.fromJson(userData);
      }
    }
    throw const ServerException('Failed to update profile');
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
