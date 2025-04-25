import 'package:get/get.dart';
import 'package:pusher_channels_flutter/pusher_channels_flutter.dart';

import '../../../core/constants/pisa_server.dart';
import '../controller/notification_controller.dart';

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

  void _onEvent(PusherEvent event) {
    data = event.data;
    channelName = event.channelName;
    eventName = event.eventName;

    final notificationController = Get.find<NotificationController>();
    notificationController.fetchNotifications();
  }
}
