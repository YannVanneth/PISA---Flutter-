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
      final decode = jsonDecode(PusherService.data);
      final notification = NotificationModel(
        title: decode['title'].toString(),
        description: decode['message'].toString(),
        date: decode['date'].toString(),
        time: decode['time'].toString(),
        isRead: decode['un_read'].toString() == "true" ? true : false,
        type: NotificationType.announcement,
      );
      notifications.add(notification);
      update();
    }
  }

  // void initPusher() async {
  //   try {
  //     PusherService().initializePusher();
  //     PusherService().pusher.subscribe(channelName: 'pisa-users');
  // await pusher.init(
  //   apiKey: PisaServer().pusherAPIKey,
  //   cluster: PisaServer().cluster,
  //   useTLS: true,
  //   onEvent: (event) {
  //     if (event.channelName == 'pisa-users') {
  //       final decode = jsonDecode(event.data);
  //       final notification = NotificationModel(
  //         title: decode['title'].toString(),
  //         description: decode['message'].toString(),
  //         date: decode['date'].toString(),
  //         time: decode['time'].toString(),
  //         isUnread: decode['un_read'].toString() == "true" ? true : false,
  //         type: NotificationType.announcement,
  //       );
  //       notifications.add(notification);
  //
  //       Get.find<HomeController>()
  //           .unReadNotification(countUnreadNotifications());
  //       update();
  //     }

  // if (event.channelName ==
  //     'private-user.${Get.find<WelcomeScreenController>().account.userId}') {
  //   if (event.eventName.toString() == 'user-notification') {
  //     final decode = jsonDecode(event.data);
  //     final notification = NotificationModel(
  //       title: decode['title'].toString(),
  //       description: decode['message'].toString(),
  //       date: decode['date'].toString(),
  //       time: decode['time'].toString(),
  //       isUnread: decode['un_read'].toString() == "true" ? true : false,
  //       type: NotificationType.announcement,
  //     );
  //     notifications.add(notification);
  //
  //     Get.find<HomeController>()
  //         .unReadNotification(countUnreadNotifications());
  //     update();
  //   }
  // }
  //
  // if (event.channelName == 'public') {
  //   if (event.eventName.toString() == 'user-notification') {
  //     final decode = jsonDecode(event.data);
  //     final notification = NotificationModel(
  //       title: decode['title'].toString(),
  //       description: decode['message'].toString(),
  //       date: decode['date'].toString(),
  //       time: decode['time'].toString(),
  //       isUnread: decode['un_read'].toString() == "true" ? true : false,
  //       type: NotificationType.announcement,
  //     );
  //     notifications.add(notification);
  //
  //     Get.find<HomeController>()
  //         .unReadNotification(countUnreadNotifications());
  //   }
  // }
  // },
  // );

  // await pusher.subscribe(channelName: 'pisa-users');
  // await pusher.connect();
  //   } catch (e) {
  //     print('ERROR: Pusher Initialization Failed: $e');
  //   }
  // }
}
