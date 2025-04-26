import '../views/notification_screen.dart';

class NotificationModel {
  late int id;
  late String title;
  late String description;
  late String date;
  late String time;
  late bool isRead;
  late NotificationType type;
  late int userId;

  NotificationModel({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.isRead = false,
    required this.type,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    id = json['id'] ?? 1;
    title = json['title'] ?? "No title";
    description = json['message'] ?? "No message";
    date = json['date'] ?? "unknown date";
    time = json['time'] ?? "unknown time";
    isRead = json['is_read'] == 1 ? true : false;
    type = json['type'].toString() == 'assignment'
        ? NotificationType.assignment
        : json['type'].toString() == 'announcement'
            ? NotificationType.announcement
            : json['type'].toString() == 'reminder'
                ? NotificationType.reminder
                : NotificationType.grade;
    userId = json['user_id'] ?? 0;
  }
}
