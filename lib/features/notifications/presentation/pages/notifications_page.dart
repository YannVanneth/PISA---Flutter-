import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/notifications/domain/entities/notification_entity.dart';
import 'package:pisa/features/notifications/presentation/controllers/notification_controller.dart';

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  final _ctrl = Get.find<NotificationController>();

  @override
  void initState() {
    super.initState();
    _ctrl.loadNotifications().then((_) => _ctrl.markAllAsRead());
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('noti_notification'.tr)),
      body: Obx(() {
        if (_ctrl.isLoading.value && _ctrl.notifications.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (_ctrl.notifications.isEmpty) {
          return RefreshIndicator(
            onRefresh: _ctrl.loadNotifications,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: EmptyStateView(
                    icon: Icons.notifications_none_rounded,
                    title: 'noti_no_notification'.tr,
                    subtitle: 'noti_no_notification_desc'.tr,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _ctrl.loadNotifications,
          child: ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: _ctrl.notifications.length,
            separatorBuilder: (_, _) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = _ctrl.notifications[index];
              return Card(
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),
                  leading: CircleAvatar(
                    backgroundColor: scheme.primaryContainer,
                    child: Icon(
                      _iconFor(item.type),
                      color: scheme.primary,
                      size: 20,
                    ),
                  ),
                  title: Text(
                    item.title,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (item.description.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          item.description,
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                      if (item.date.isNotEmpty || item.time.isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          '${item.date} ${item.time}'.trim(),
                          style: textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  IconData _iconFor(NotificationType type) {
    return switch (type) {
      NotificationType.like => Icons.favorite_rounded,
      NotificationType.reply => Icons.reply_rounded,
      NotificationType.announcement => Icons.campaign_rounded,
      NotificationType.general => Icons.notifications_rounded,
    };
  }
}
