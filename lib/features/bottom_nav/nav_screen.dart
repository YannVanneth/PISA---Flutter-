import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/chat/chat_screen.dart';

import '../authentication/views/setting_screen.dart';
import '../home_screen/views/home_view.dart';
import '../wistlist_screen/wistlist_screen.dart';
import 'controller/nav_controller.dart';

class NavigationBarScreen extends GetView<NavController> {
  const NavigationBarScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        body: IndexedStack(
          index: controller.currentIndex.value,
          children: [
            HomeView(
              account: controller.account.value,
            ),
            WistlistScreen(),
            ChatScreen(),
            SettingsScreen(
              account: controller.account.value,
            ),
          ],
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: controller.currentIndex.value,
          onTap: (index) => controller.changePage(index),
          type: BottomNavigationBarType.fixed,
          backgroundColor: isDarkMode ? Colors.black : Colors.white,
          selectedItemColor: AppColor.secondaryColor,
          unselectedItemColor:
              isDarkMode ? Colors.grey.shade600 : Colors.grey.shade400,
          elevation: isDarkMode ? 0 : 8,
          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'nav_home'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'nav_favorite'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.chat),
              label: 'nav_chat'.tr,
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'nav_setting'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
