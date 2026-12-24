import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/controllers/app_controller.dart';
import 'package:pisa/core/widgets/state_views.dart';
import 'package:pisa/features/chat/presentation/pages/chat_page.dart';
import 'package:pisa/features/favorites/presentation/pages/favorites_page.dart';
import 'package:pisa/features/navigation/presentation/controllers/navigation_controller.dart';
import 'package:pisa/features/recipes/presentation/pages/home_page.dart';
import 'package:pisa/features/settings/presentation/pages/settings_page.dart';

class NavigationPage extends GetView<NavigationController> {
  const NavigationPage({super.key});

  static const _pages = [
    HomePage(),
    FavoritesPage(),
    ChatPage(),
    SettingsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final appCtrl = Get.find<AppController>();
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Obx(() {
      if (!appCtrl.isConnected.value) {
        return LostConnectionView(onRetry: appCtrl.checkConnectivity);
      }

      final current = controller.currentIndex.value;
      return Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: current,
          children: _pages,
        ),
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
            child: Container(
              height: 66,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              decoration: BoxDecoration(
                color: scheme.surface,
                borderRadius: BorderRadius.circular(28),
                border: Border.all(color: scheme.outline),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.08),
                    blurRadius: 22,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _NavDockItem(
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home_rounded,
                    label: 'nav_home'.tr,
                    selected: current == 0,
                    onTap: () => controller.changeTab(0),
                  ),
                  _NavDockItem(
                    icon: Icons.favorite_outline_rounded,
                    selectedIcon: Icons.favorite_rounded,
                    label: 'nav_favorite'.tr,
                    selected: current == 1,
                    onTap: () => controller.changeTab(1),
                  ),
                  _NavDockItem(
                    icon: Icons.auto_awesome_outlined,
                    selectedIcon: Icons.auto_awesome_rounded,
                    label: 'nav_chat'.tr,
                    selected: current == 2,
                    onTap: () => controller.changeTab(2),
                  ),
                  _NavDockItem(
                    icon: Icons.person_outline_rounded,
                    selectedIcon: Icons.person_rounded,
                    label: 'nav_setting'.tr,
                    selected: current == 3,
                    onTap: () => controller.changeTab(3),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}

class _NavDockItem extends StatelessWidget {
  final IconData icon;
  final IconData selectedIcon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavDockItem({
    required this.icon,
    required this.selectedIcon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return InkWell(
      borderRadius: BorderRadius.circular(22),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOutCubic,
        padding: EdgeInsets.symmetric(
          horizontal: selected ? 16 : 12,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: selected ? scheme.primaryContainer : Colors.transparent,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              selected ? selectedIcon : icon,
              size: 22,
              color: selected ? scheme.primary : scheme.onSurfaceVariant,
            ),
            if (selected) ...[
              const SizedBox(width: 7),
              Text(
                label,
                style: TextStyle(
                  color: scheme.primary,
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
