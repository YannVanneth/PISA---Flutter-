import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:pisa/core/services/local_notification_service.dart';

/// Top-level entry point required by Firebase Messaging for background isolates.
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  debugPrint('FCM background message: ${message.notification?.title}');
}

class FirebaseMessagingService {
  FirebaseMessagingService._();

  static final FirebaseMessagingService instance = FirebaseMessagingService._();

  final FirebaseMessaging _messaging = FirebaseMessaging.instance;

  Future<void> initialize() async {
    try {
      await _messaging.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      final fcmToken = await _messaging.getToken();
      if (kDebugMode) {
        debugPrint('FCM Token: $fcmToken');
      }

      FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        final notification = message.notification;
        if (notification != null) {
          LocalNotificationService.instance.showNotification(
            title: notification.title ?? 'PISA',
            body: notification.body ?? '',
          );
        }
      });
    } catch (e) {
      debugPrint('FirebaseMessagingService init error: $e');
    }
  }
}
