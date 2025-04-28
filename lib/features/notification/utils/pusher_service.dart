import 'dart:convert';

import 'package:get/get.dart';
import 'package:pisa/core/utils/pisa_notification.dart';
import 'package:pisa/features/details/controller/detail_screen_controller.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import '../../../core/constants/pisa_server.dart';
import '../../details/model/comment_model.dart';
import '../controller/notification_controller.dart';
import '../model/notification_model.dart';

class PusherService {
  static final PusherChannelsFlutter _pusher =
      PusherChannelsFlutter.getInstance();

  static dynamic data;
  static String channelName = '';
  static String eventName = '';

  PusherChannelsFlutter get pusher => _pusher;

  void initializePusher() async {
    try {
      _pusher.init(
        apiKey: PisaServer().pusherAPIKey,
        cluster: PisaServer().cluster,
        useTLS: true,
        onEvent: _onEvent,
      );

      _pusher.connect();
    } catch (e) {
      print("Error initializing Pusher: $e");
    }
  }

  void disconnectPusher() {
    _pusher.disconnect();
  }

  void _onEvent(PusherEvent event) async {
    data = event.data;
    channelName = event.channelName;
    eventName = event.eventName;

    final notificationController = Get.find<NotificationController>();
    notificationController.fetchNotifications();

    if (event.data == null ||
        event.data.isEmpty ||
        event.data['title'] == 'null') {
      return;
    }

    if (event.eventName == 'comment.post') {
      final comment = CommentModel.fromJson(jsonDecode(event.data));
      final detailController = Get.find<DetailScreenController>();

      bool isCommentExist = detailController.allComments
          .any((element) => element.userCommentId == comment.userCommentId);

      if (!isCommentExist) {
        if (comment.profileId.userProfileId !=
            detailController.account.userProfileId) {
          detailController.allComments.add(comment);

          detailController.allComments.removeWhere(
            (element) => element.userCommentId == comment.userCommentId,
          );
          await detailController.refreshComments();
        }
      }
    }

    if (event.eventName == 'comment.reply' ||
        event.eventName == 'comment.like') {
      final notification = NotificationModel.fromJson(jsonDecode(event.data));
      final controller = Get.find<NotificationController>();
      controller.notifications.add(notification);
      controller.notifications.removeWhere(
        (element) => element.id == notification.id,
      );

      PisaNotification().showNotification(
        title: notification.title,
        body: notification.description,
      );
      controller.update();
    }
  }
}
