import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/routes/app_routes.dart';
import 'package:pisa/core/theme/theme_controller.dart';
import 'package:pisa/core/translations/app_translations.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = Get.find<AuthController>();
    final themeCtrl = Get.find<ThemeController>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('settings_title'.tr)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Obx(() {
            final user = auth.currentUser.value;
            final avatarUrl = user?.imageUrl;
            return Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: scheme.primaryContainer,
                      backgroundImage:
                          (avatarUrl != null && avatarUrl.isNotEmpty)
                              ? NetworkImage(avatarUrl)
                              : null,
                      child: (avatarUrl == null || avatarUrl.isEmpty)
                          ? Icon(
                              Icons.person_rounded,
                              size: 32,
                              color: scheme.primary,
                            )
                          : null,
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user?.fullName ?? 'PISA Chef',
                            style: textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            user?.email ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        if (user != null) {
                          auth.setCurrentUser(user);
                        }
                        Get.toNamed(AppRoutes.updateProfile);
                      },
                      icon: const Icon(Icons.edit_outlined),
                      tooltip: 'change_info'.tr,
                    ),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                Obx(
                  () => SwitchListTile(
                    secondary: Icon(
                      themeCtrl.isDarkMode
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                      color: scheme.primary,
                    ),
                    title: Text('theme'.tr),
                    subtitle: Text(
                      themeCtrl.isDarkMode ? 'dark_mode'.tr : 'light_mode'.tr,
                    ),
                    value: themeCtrl.isDarkMode,
                    onChanged: (_) => themeCtrl.toggleTheme(),
                  ),
                ),
                const Divider(height: 1),
                Obx(
                  () => ListTile(
                    leading: Icon(Icons.translate_rounded, color: scheme.primary),
                    title: Text('language'.tr),
                    trailing: SegmentedButton<AppLanguage>(
                      showSelectedIcon: false,
                      segments: [
                        ButtonSegment(
                          value: AppLanguage.english,
                          label: Text('english'.tr),
                        ),
                        ButtonSegment(
                          value: AppLanguage.khmer,
                          label: Text('khmer'.tr),
                        ),
                      ],
                      selected: {
                        themeCtrl.isKhmer
                            ? AppLanguage.khmer
                            : AppLanguage.english,
                      },
                      onSelectionChanged: (selection) {
                        themeCtrl.changeLanguage(selection.first);
                      },
                    ),
                  ),
                ),
                const Divider(height: 1),
                ListTile(
                  leading:
                      Icon(Icons.person_outline_rounded, color: scheme.primary),
                  title: Text('change_info'.tr),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () {
                    final user = auth.currentUser.value;
                    if (user != null) auth.setCurrentUser(user);
                    Get.toNamed(AppRoutes.updateProfile);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: Icon(Icons.logout_rounded, color: scheme.error),
              title: Text(
                'logout'.tr,
                style: TextStyle(
                  color: scheme.error,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () => _confirmLogout(context, auth),
            ),
          ),
        ],
      ),
    );
  }

  void _confirmLogout(BuildContext context, AuthController auth) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('logout'.tr),
        content: Text('logout_confirm'.tr),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: Text('cancel'.tr),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(ctx).colorScheme.error,
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              auth.logout();
            },
            child: Text('logout'.tr),
          ),
        ],
      ),
    );
  }
}
