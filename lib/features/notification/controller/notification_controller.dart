import 'dart:convert';

import 'package:get/get.dart';
import 'package:pisa/features/notification/utils/notificationHelper.dart';
import 'package:pisa/features/notification/utils/pusher_service.dart';

import '../model/notification_model.dart';
import '../views/notification_screen.dart';

class NotificationController extends GetxController {
  final notifications = <NotificationModel>[].obs;
  @override
  void onInit() {
    super.onInit();
    notifications(NotificationHelper.notifications);
  }

  int countUnreadNotifications() {
    return notifications.where((element) => element.isRead).length;
  }

  Future<void> markAsRead() async {
    for (var element in notifications) {
      element.isRead = false;
    }
  }

  void fetchNotifications() {
    if (PusherService.channelName == 'pisa-users') {
      if (PusherService.data == null ||
          PusherService.data.isEmpty ||
          PusherService.data['title'] == 'null') {
        return;
      }

      final decode = jsonDecode(PusherService.data);
      final notification = NotificationModel(
        title: decode['title'].toString(),
        description: decode['message'].toString(),
        date: decode['date'].toString(),
        time: decode['time'].toString(),
        isRead: decode['un_read'].toString() == "true" ? true : false,
        type: NotificationType.announcement,
      );
      if (decode['title'] == 'null') {
        return;
      }
      notifications.add(notification);
      update();
    }
  }
}
