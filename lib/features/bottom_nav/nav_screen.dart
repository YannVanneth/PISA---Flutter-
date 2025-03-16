import 'package:cuberto_bottom_bar/cuberto_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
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
    ChatView(),
    SettingScreen(),
  ];

  final Color _inactiveColor = AppColor.secondaryColor;

  final List<TabData> tabs = [
    TabData(
      key: const Key("Home"),
      iconData: Icons.home,
      title: "Home",
      tabColor: Colors.blue,
    ),
    TabData(
      key: const Key("wistlist"),
      iconData: Icons.favorite,
      title: "Favorite",
      tabColor: Colors.green,
    ),
    TabData(
      key: const Key("Chat"),
      iconData: Icons.chat,
      title: "PISA-Chat",
      tabColor: Colors.red,
    ),
    TabData(
      key: const Key("Account"),
      iconData: Icons.person,
      title: "Account",
      tabColor: Colors.red,
    ),
  ];

  @override
  Widget build(BuildContext context) {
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
          backgroundColor: Colors.white,
          selectedItemColor: AppColor.secondaryColor,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.favorite),
              label: 'Favorite',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: 'Settings',
            ),
          ],
        ),
      ),
    );
  }
}
