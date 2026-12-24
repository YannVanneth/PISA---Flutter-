import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class StorageKeys {
  StorageKeys._();

  static const token = 'TOKEN';
  static const isLoggedIn = 'IS_LOGIN';
  static const userAccount = 'USER_ACCOUNT';
  static const loginWith = 'LOGIN_WITH';
  static const themeMode = 'THEME_MODE';
  static const locale = 'LOCALE';
}

/// Consistent wrapper around [FlutterSecureStorage] across all features.
class SecureStorageService {
  SecureStorageService._();

  static final SecureStorageService instance = SecureStorageService._();

  final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Future<String?> read(String key) async {
    try {
      return await _storage.read(key: key);
    } catch (e) {
      debugPrint('SecureStorage read($key) error: $e');
      return null;
    }
  }

  Future<void> write(String key, String value) async {
    try {
      await _storage.write(key: key, value: value);
    } catch (e) {
      debugPrint('SecureStorage write($key) error: $e');
    }
  }

  Future<void> delete(String key) async {
    try {
      await _storage.delete(key: key);
    } catch (e) {
      debugPrint('SecureStorage delete($key) error: $e');
    }
  }

  Future<void> writeJson(String key, Map<String, dynamic> data) =>
      write(key, jsonEncode(data));

  Future<Map<String, dynamic>?> readJson(String key) async {
    final raw = await read(key);
    if (raw == null || raw.isEmpty) return null;
    try {
      final decoded = jsonDecode(raw);
      return decoded is Map<String, dynamic> ? decoded : null;
    } catch (e) {
      debugPrint('SecureStorage readJson($key) error: $e');
      return null;
    }
  }

  Future<void> clearSession() async {
    await Future.wait([
      delete(StorageKeys.token),
      delete(StorageKeys.isLoggedIn),
      delete(StorageKeys.userAccount),
      delete(StorageKeys.loginWith),
    ]);
  }
}
