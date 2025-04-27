import 'package:firebase_messaging/firebase_messaging.dart';

import '../utils/pisa_notification.dart';

class FirebaseService {
  final _firebaseMessaging = FirebaseMessaging.instance;

  Future<void> initNotification() async {
    await _firebaseMessaging.requestPermission();
    final fcmToken = await _firebaseMessaging.getToken();
    if (fcmToken != null) {
      print("FCM Token: $fcmToken");
    } else {
      print("Failed to get FCM token");
    }

    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      PisaNotification().showNotification(
        id: 0,
        title: message.notification?.title ?? "",
        body: message.notification?.body ?? "",
        payload: message.data['payload'] ?? "",
      );
    });
  }

  Future<void> handleBackgroundMessage(RemoteMessage message) async {
    print(
        "======================================= NOTIFICATION =======================================");
    print("title : ${message.notification?.title}");
    print("body : ${message.notification?.body}");
    print("data : ${message.data}");
  }
}
