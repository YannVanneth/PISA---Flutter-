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
        padding: const EdgeInsets.fromLTRB(18, 16, 18, 108),
        children: [
          // Emerald Profile Banner
          Obx(() {
            final user = auth.currentUser.value;
            final avatarUrl = user?.imageUrl;
            return Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [Color(0xFF18181B), Color(0xFF27272A)],
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.white.withValues(alpha: 0.22),
                    backgroundImage: (avatarUrl != null && avatarUrl.isNotEmpty)
                        ? NetworkImage(avatarUrl)
                        : null,
                    child: (avatarUrl == null || avatarUrl.isEmpty)
                        ? const Icon(
                            Icons.person_rounded,
                            size: 32,
                            color: Colors.white,
                          )
                        : null,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Flexible(
                              child: Text(
                                user?.fullName ?? 'PISA Chef',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            if (user?.isVerified == true) ...[
                              const SizedBox(width: 6),
                              const Icon(
                                Icons.verified_rounded,
                                size: 17,
                                color: Color(0xFFF59E0B),
                              ),
                            ],
                          ],
                        ),
                        const SizedBox(height: 3),
                        Text(
                          user?.email ?? '',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall?.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton.filledTonal(
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withValues(alpha: 0.2),
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      if (user != null) auth.setCurrentUser(user);
                      Get.toNamed(AppRoutes.updateProfile);
                    },
                    icon: const Icon(Icons.edit_outlined, size: 20),
                    tooltip: 'change_info'.tr,
                  ),
                ],
              ),
            );
          }),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              'PREFERENCES',
              style: textTheme.labelSmall?.copyWith(
                color: scheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Card(
            child: Column(
              children: [
                Obx(
                  () => SwitchListTile(
                    secondary: _SettingIconBadge(
                      icon: themeCtrl.isDarkMode
                          ? Icons.dark_mode_rounded
                          : Icons.light_mode_rounded,
                    ),
                    title: Text(
                      'theme'.tr,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text(
                      themeCtrl.isDarkMode ? 'dark_mode'.tr : 'light_mode'.tr,
                    ),
                    value: themeCtrl.isDarkMode,
                    onChanged: (_) => themeCtrl.toggleTheme(),
                  ),
                ),
                Divider(height: 1, color: scheme.outline),
                Obx(
                  () => ListTile(
                    leading: const _SettingIconBadge(
                      icon: Icons.translate_rounded,
                    ),
                    title: Text(
                      'language'.tr,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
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
                Divider(height: 1, color: scheme.outline),
                ListTile(
                  leading: const _SettingIconBadge(
                    icon: Icons.person_outline_rounded,
                  ),
                  title: Text(
                    'change_info'.tr,
                    style: const TextStyle(fontWeight: FontWeight.w600),
                  ),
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
          const SizedBox(height: 18),
          Card(
            child: ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: scheme.error.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(Icons.logout_rounded, color: scheme.error, size: 20),
              ),
              title: Text(
                'logout'.tr,
                style: TextStyle(
                  color: scheme.error,
                  fontWeight: FontWeight.w700,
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

class _SettingIconBadge extends StatelessWidget {
  final IconData icon;

  const _SettingIconBadge({required this.icon});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: scheme.primaryContainer,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: scheme.primary, size: 20),
    );
  }
}
