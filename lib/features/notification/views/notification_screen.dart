import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:get/get.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';

class NotificationScreen extends GetView<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.theme;
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        surfaceTintColor: theme.scaffoldBackgroundColor,
        title: Text(
          'noti_notification'.tr,
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: theme.appBarTheme.backgroundColor,
      ),
      body: Obx(
        () => controller.notifications.isNotEmpty
            ? ListView.separated(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                itemCount: controller.notifications.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final notification = controller.notifications[index];
                  return NotificationCard(
                    title: notification.title,
                    description: notification.description,
                    date: notification.date,
                    time: notification.time,
                    isUnread: notification.isRead,
                    type: notification.type,
                  );
                },
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  spacing: 5,
                  children: [
                    Icon(Icons.notifications,
                        size: 32,
                        color: Get.isDarkMode ? Colors.white : Colors.black38),
                    Text(
                      "noti_no_notification".tr,
                      style: TextStyle(
                        fontSize: 16,
                        color:
                            theme.textTheme.bodyLarge?.color?.withOpacity(0.7),
                      ),
                    )
                  ],
                ),
              ),
      ),
    );
  }
}

enum NotificationType {
  assignment,
  announcement,
  reminder,
  grade,
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String description;
  final String date;
  final String time;
  final bool isUnread;
  final NotificationType type;

  const NotificationCard({
    super.key,
    required this.title,
    required this.description,
    required this.date,
    required this.time,
    this.isUnread = false,
    required this.type,
  });

  IconData _getIcon() {
    switch (type) {
      case NotificationType.assignment:
        return Icons.assignment_rounded;
      case NotificationType.announcement:
        return Icons.campaign_rounded;
      case NotificationType.reminder:
        return Icons.alarm_rounded;
      case NotificationType.grade:
        return Icons.grade_rounded;
    }
  }

  Color _getColor(ThemeData theme) {
    switch (type) {
      case NotificationType.assignment:
        return theme.colorScheme.primary;
      case NotificationType.announcement:
        return theme.colorScheme.error;
      case NotificationType.reminder:
        return theme.colorScheme.tertiary;
      case NotificationType.grade:
        return theme.colorScheme.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Bounceable(
      onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          color: isUnread
              ? theme.cardColor.withOpacity(0.7)
              : theme.cardColor.withOpacity(0.5),
          borderRadius: BorderRadius.circular(12),
          border: isUnread
              ? Border.all(color: theme.colorScheme.primary.withOpacity(0.5))
              : null,
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: _getColor(theme).withOpacity(0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _getIcon(),
                  color: _getColor(theme),
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  isUnread ? FontWeight.w600 : FontWeight.w500,
                              color: theme.textTheme.bodyLarge?.color,
                            ),
                          ),
                        ),
                        if (isUnread)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary.withOpacity(0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              "NEW",
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: theme.colorScheme.primary,
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: TextStyle(
                        fontSize: 14,
                        color:
                            theme.textTheme.bodyMedium?.color?.withOpacity(0.8),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 14,
                          color: theme.textTheme.bodySmall?.color
                              ?.withOpacity(0.7),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          "$date • $time",
                          style: TextStyle(
                            fontSize: 12,
                            color: theme.textTheme.bodySmall?.color
                                ?.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
