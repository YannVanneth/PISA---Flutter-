import 'package:cuberto_bottom_bar/cuberto_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/authentication/views/setting_screen.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/chatbot/view/chat_bot.dart';
import 'package:pisa/features/home_screen/views/home_view.dart';
import 'package:pisa/features/settings/setting_screen.dart';
import 'package:pisa/features/wistlist_screen/wistlist_screen.dart';

import 'controller/nav_controller.dart';

class NavigationBarScreen extends StatefulWidget {
  const NavigationBarScreen({super.key});

  @override
  State<NavigationBarScreen> createState() => _NavigationBarScreenState();
}

class _NavigationBarScreenState extends State<NavigationBarScreen> {
  final NavController navController = Get.put(NavController());

  final List<Widget> screens = [
    HomeView(),
    WistlistScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Obx(
      () => Scaffold(
        body: IndexedStack(
          index: navController.currentIndex.value,
          children: screens,
        ),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: navController.currentIndex.value,
          onTap: (index) => navController.changePage(index),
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
              icon: Icon(Icons.settings),
              label: 'nav_setting'.tr,
            ),
          ],
        ),
      ),
    );
  }
}
