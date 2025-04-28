import 'dart:io';

import 'package:dio/dio.dart';
import 'package:pisa/core/constants/pisa_server.dart';
import 'package:pisa/features/notification/model/notification_model.dart';

class NotificationHelper {
  NotificationHelper._();

  static List<NotificationModel> notifications = [];

  static Future<void> loadNotification() async {
    try {
      final response = await PisaServer().dio.get(
            '${PisaServer().baseURL}/v1/notifications',
            options: Options(headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            }),
          );

      if (response.data['error'] == null && response.statusCode == 200) {
        notifications.clear();
        if (response.data['data'] == null || response.data['data'].isEmpty) {
          return;
        }

        final data = response.data['data'];

        for (var item in data) {
          addNotification(NotificationModel.fromJson(item));
        }
      }
    } catch (e) {
      print(e);
    }
  }

  static void addNotification(NotificationModel notification) {
    notifications.add(notification);
  }

  static void removeNotification(NotificationModel notification) {
    notifications.remove(notification);
  }

  static void clearNotifications() {
    notifications.clear();
  }

  static List<NotificationModel> getUnreadNotifications() {
    return notifications.where((notification) => notification.isRead).toList();
  }

  static int countUnreadNotifications() {
    return notifications.where((notification) => notification.isRead).length;
  }
}
