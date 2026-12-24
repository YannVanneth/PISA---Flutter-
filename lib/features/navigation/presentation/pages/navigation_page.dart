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

    return Obx(() {
      if (!appCtrl.isConnected.value) {
        return LostConnectionView(onRetry: appCtrl.checkConnectivity);
      }

      return Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: _pages,
        ),
        bottomNavigationBar: NavigationBar(
          selectedIndex: controller.currentIndex.value,
          onDestinationSelected: controller.changeTab,
          destinations: [
            NavigationDestination(
              icon: const Icon(Icons.home_outlined),
              selectedIcon: const Icon(Icons.home_rounded),
              label: 'nav_home'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.favorite_outline_rounded),
              selectedIcon: const Icon(Icons.favorite_rounded),
              label: 'nav_favorite'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.auto_awesome_outlined),
              selectedIcon: const Icon(Icons.auto_awesome_rounded),
              label: 'nav_chat'.tr,
            ),
            NavigationDestination(
              icon: const Icon(Icons.settings_outlined),
              selectedIcon: const Icon(Icons.settings_rounded),
              label: 'nav_setting'.tr,
            ),
          ],
        ),
      );
    });
  }
}
