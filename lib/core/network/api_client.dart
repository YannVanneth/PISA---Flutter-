import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pisa/core/config/app_env.dart';
import 'package:pisa/core/storage/secure_storage_service.dart';

/// Singleton HTTP client built on Dio with a single auth interceptor.
class ApiClient {
  ApiClient._() {
    _dio = Dio(
      BaseOptions(
        baseUrl: AppEnv.apiUrl,
        connectTimeout: const Duration(seconds: 20),
        receiveTimeout: const Duration(seconds: 20),
        headers: const {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        responseType: ResponseType.json,
      ),
    );

    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          if (_token.isNotEmpty) {
            options.headers['Authorization'] = 'Bearer $_token';
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (kDebugMode) {
            debugPrint(
              'ApiClient error [${e.response?.statusCode}] ${e.requestOptions.path}: ${e.message}',
            );
          }
          return handler.next(e);
        },
      ),
    );
  }

  static final ApiClient instance = ApiClient._();

  late final Dio _dio;
  String _token = '';

  Dio get dio => _dio;
  String get baseUrl => AppEnv.apiUrl;
  String get token => _token;

  Future<void> loadToken() async {
    _token = await SecureStorageService.instance.read(StorageKeys.token) ?? '';
  }

  Future<void> saveToken(String newToken) async {
    _token = newToken;
    await SecureStorageService.instance.write(StorageKeys.token, newToken);
  }

  Future<void> clearToken() async {
    _token = '';
    await SecureStorageService.instance.delete(StorageKeys.token);
  }
}
