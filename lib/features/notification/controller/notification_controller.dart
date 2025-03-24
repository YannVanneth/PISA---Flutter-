import 'dart:convert';

import 'package:get/get.dart';
import 'package:pisa/features/home_screen/controller/home_controller.dart';
import 'package:pisa/features/notification/views/notification_screen.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import '../../../core/constants/pisa_server.dart';
import '../model/notification_model.dart';

class NotificationController extends GetxController {
  final message = "No message yet".obs;
  final notifications = <NotificationModel>[].obs;
  final PusherChannelsFlutter pusher = PusherChannelsFlutter.getInstance();
  @override
  void onInit() {
    super.onInit();
    initPusher();
  }

  @override
  void onClose() {
    pusher.disconnect();
    super.onClose();
  }

  int countUnreadNotifications() {
    return notifications.where((element) => element.isUnread).length;
  }

  Future<void> markAsRead() async {
    for (var element in notifications) {
      element.isUnread = false;
    }
  }

  void initPusher() async {
    try {
      await pusher.init(
        apiKey: PisaServer().pusherAPIKey,
        cluster: PisaServer().cluster,
        useTLS: true,
        onEvent: (event) {
          if (event.eventName.toString() == 'user-notification') {
            final decode = jsonDecode(event.data);
            final notification = NotificationModel(
              title: decode['title'].toString(),
              description: decode['message'].toString(),
              date: decode['date'].toString(),
              time: decode['time'].toString(),
              isUnread: decode['un_read'].toString() == "true" ? true : false,
              type: NotificationType.announcement,
            );
            notifications.add(notification);

            Get.find<HomeController>()
                .unReadNotification(countUnreadNotifications());
          }
        },
      );

      await pusher.subscribe(channelName: 'public');
      await pusher.connect();
    } catch (e) {
      print('ERROR: Pusher Initialization Failed: $e');
    }
  }
}
