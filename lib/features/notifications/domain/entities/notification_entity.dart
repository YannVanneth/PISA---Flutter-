enum NotificationType {
  announcement,
  reply,
  like,
  general,
}

class NotificationEntity {
  final int id;
  final String title;
  final String description;
  final String date;
  final String time;
  final bool isRead;
  final NotificationType type;

  const NotificationEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.isRead = false,
    this.type = NotificationType.general,
  });

  NotificationEntity copyWith({bool? isRead}) {
    return NotificationEntity(
      id: id,
      title: title,
      description: description,
      date: date,
      time: time,
      isRead: isRead ?? this.isRead,
      type: type,
    );
  }
}
