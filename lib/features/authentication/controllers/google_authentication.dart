import 'package:dio/dio.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final GoogleSignIn _googleSignIn = GoogleSignIn(
    forceCodeForRefreshToken: true,
    signInOption: SignInOption.values.first,
    scopes: ['email'],
    clientId:
        '131856609178-og931k22pckq207ispv595311ci5k527.apps.googleusercontent.com',
    serverClientId:
        '131856609178-2frfm5thrdbkm7p3u37jkbmhof5854o0.apps.googleusercontent.com',
  );
  final Dio _dio = Dio();
  final _storage = const FlutterSecureStorage();

  final String baseUrl = "https://sheep-big-generally.ngrok-free.app/api";

  Future<Map<String, dynamic>> signInWithGoogle() async {
    String? code;

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) {
        throw Exception("Google User is null");
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      if (googleAuth.accessToken == null) {
        throw Exception("Google Access Token is null");
      }

      var response = await _dio.post("$baseUrl/auth/google/callback",
          data: {
            'id_token': googleAuth.idToken,
            'access_token': googleAuth.accessToken,
          },
          options: Options(
            responseType: ResponseType.json,
            headers: {
              'Content-Type': 'application/json',
            },
          ));

      if (response.statusCode == 200 &&
          response.data['user_profile_id'] != null) {
        // await _storage.write(
        //     key: 'access_token', value: response.data['user_profile_id']);

        return response.data;
      }

      return {
        'error': 'Failed to login with Google',
      };
    } on DioException catch (e) {
      return {
        'error':
            "${e.response?.statusCode} - ${e.response?.data} - client id : $code",
      };
    } catch (e) {
      return {
        'error': e.toString(),
      };
    }
  }

  Future<void> logout() async {
    await _googleSignIn.signOut();
    await _storage.delete(key: 'user_profile_id');
  }

  Future<String?> getToken() async {
    return await _storage.read(key: 'user_profile_id');
  }

  Future<Response> getSecureData(String endpoint) async {
    final token = await getToken();
    if (token == null) throw Exception("No authentication token found.");

    _dio.options.headers["Authorization"] = "Bearer $token";

    return await _dio.get("$baseUrl/$endpoint");
  }

  Future<bool> loginWithFacebook() async {
    try {
      var facebookLogin = await FacebookAuth.instance.login();

      if (facebookLogin.status == LoginStatus.success) {
        var accessToken = facebookLogin.accessToken!.tokenString;

        // final response = await _dio.post("$baseUrl/auth/facebook/callback",
        //     data: {
        //       'access_token': facebookLogin.accessToken!.tokenString,
        //     },
        //     options: Options(
        //       responseType: ResponseType.json,
        //       headers: {
        //         'Content-Type': 'application/json',
        //       },
        //     ));

        // if (response.statusCode == 200 &&
        //     response.data['access_token'] != null) {
        //   // await _storage.write(
        //   //     key: 'access_token', value: response.data['access_token']);
        //   return true;
        // }
      }

      return true;
    } catch (e) {
      return false;
      print(e);
    }
  }
}
