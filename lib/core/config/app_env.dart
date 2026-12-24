import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Centralized environment configuration loaded from `.env` (optional at runtime).
class AppEnv {
  AppEnv._();

  static Future<void> load() async {
    try {
      await dotenv.load(fileName: '.env');
    } catch (e) {
      debugPrint('AppEnv: .env not loaded ($e); falling back to defaults.');
    }
  }

  static String _read(String key, {String fallback = ''}) {
    if (!dotenv.isInitialized) return fallback;
    final value = dotenv.env[key];
    return (value != null && value.isNotEmpty) ? value : fallback;
  }

  static String get apiUrl =>
      _read('API_URL', fallback: 'https://pisa-ant-training.works/api');

  static String get googleAndroidClientId => _read('GOOGLE_CLIENT');

  static String get googleServerClientId => _read('SERVER_CLIENT');

  static String get pusherApiKey => _read('PUSHER_API_KEY');

  static String get pusherCluster => _read('PUSHER_CLUSTER', fallback: 'ap1');

  static String get geminiApiKey => _read('GEMINI_API_KEY');
}
