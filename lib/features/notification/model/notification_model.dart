import '../views/notification_screen.dart';

class NotificationModel {
  late String title;
  late String description;
  late String date;
  late String time;
  late bool isUnread;
  late NotificationType type;

  NotificationModel({
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.isUnread = false,
    required this.type,
  });

  NotificationModel.fromJson(Map<String, dynamic> json) {
    title = json['title'];
    description = json['message'];
    date = json['date'] ?? "";
    time = json['time'];
    isUnread = json['is_read'] == 1 ? true : false;
    type = json['type'].toString() == 'assignment'
        ? NotificationType.assignment
        : json['type'].toString() == 'announcement'
            ? NotificationType.announcement
            : json['type'].toString() == 'reminder'
                ? NotificationType.reminder
                : NotificationType.grade;
  }
}
