import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:pisa/core/services/local_notification_service.dart';
import 'package:pisa/core/services/pusher_service.dart';
import 'package:pisa/features/notifications/domain/entities/notification_entity.dart';
import 'package:pisa/features/notifications/domain/repositories/notification_repository.dart';

class NotificationController extends GetxController {
  final NotificationRepository repository;

  NotificationController({required this.repository});

  final RxList<NotificationEntity> notifications = <NotificationEntity>[].obs;
  final RxBool isLoading = false.obs;
  StreamSubscription<PusherEventPayload>? _pusherSub;

  int get unreadCount => notifications.where((n) => !n.isRead).length;

  @override
  void onInit() {
    super.onInit();
    _pusherSub = PusherService.instance.events.listen(_handlePusherEvent);
  }

  @override
  void onClose() {
    _pusherSub?.cancel();
    super.onClose();
  }

  Future<void> loadNotifications() async {
    isLoading.value = true;
    try {
      final list = await repository.getNotifications();
      notifications.assignAll(list);
    } catch (e) {
      debugPrint('NotificationController load error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> markAllAsRead() async {
    notifications.assignAll(
      notifications.map((n) => n.copyWith(isRead: true)).toList(),
    );
    try {
      await repository.markAllAsRead();
    } catch (e) {
      debugPrint('NotificationController markAllAsRead error: $e');
    }
  }

  void _handlePusherEvent(PusherEventPayload event) {
    if (event.eventName == 'comment.reply' ||
        event.eventName == 'comment.like' ||
        event.channelName == 'pisa-users') {
      final d = event.data;
      final item = NotificationEntity(
        id: int.tryParse('${d['id'] ?? DateTime.now().millisecondsSinceEpoch}') ??
            DateTime.now().millisecondsSinceEpoch,
        title: d['title']?.toString() ?? 'PISA',
        description: d['message']?.toString() ?? '',
        date: d['date']?.toString() ?? '',
        time: d['time']?.toString() ?? '',
        isRead: false,
        type: event.eventName == 'comment.like'
            ? NotificationType.like
            : event.eventName == 'comment.reply'
                ? NotificationType.reply
                : NotificationType.announcement,
      );

      if (!notifications.any((n) => n.id == item.id)) {
        notifications.insert(0, item);
      }

      LocalNotificationService.instance.showNotification(
        title: item.title,
        body: item.description,
      );
    }
  }
}
