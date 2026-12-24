import 'package:pisa/core/network/api_client.dart';
import 'package:pisa/features/notifications/domain/entities/notification_entity.dart';
import 'package:pisa/features/notifications/domain/repositories/notification_repository.dart';

class NotificationRepositoryImpl implements NotificationRepository {
  final ApiClient _api;

  NotificationRepositoryImpl({ApiClient? api})
      : _api = api ?? ApiClient.instance;

  @override
  Future<List<NotificationEntity>> getNotifications() async {
    final response = await _api.dio.get('/v1/notifications');
    final body = response.data;
    final list = body is Map && body['data'] is List ? body['data'] as List : const [];

    return list.whereType<Map<String, dynamic>>().map((json) {
      return NotificationEntity(
        id: int.tryParse('${json['id'] ?? 0}') ?? 0,
        title: json['title']?.toString() ?? 'Notification',
        description: json['message']?.toString() ?? '',
        date: json['date']?.toString() ?? '',
        time: json['time']?.toString() ?? '',
        isRead: json['is_read'] == true || json['is_read'] == 1,
        type: _parseType(json['type']?.toString()),
      );
    }).toList();
  }

  @override
  Future<void> markAllAsRead() async {
    await _api.dio.post('/v1/notifications/reads');
  }

  NotificationType _parseType(String? raw) {
    return switch (raw) {
      'announcement' => NotificationType.announcement,
      'reply' => NotificationType.reply,
      'like' => NotificationType.like,
      _ => NotificationType.general,
    };
  }
}
