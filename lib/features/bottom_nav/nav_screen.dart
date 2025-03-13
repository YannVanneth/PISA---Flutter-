import 'package:cuberto_bottom_bar/cuberto_bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/features/chatbot/view/chat_bot.dart';
import 'package:pisa/features/details/detail_screen.dart';
import 'package:pisa/features/home_screen/views/home_view.dart';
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
    DetailScreen(),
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
      key: const Key("Settings"),
      iconData: Icons.settings,
      title: "Settings",
      tabColor: Colors.red,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        body: PageView(
          controller: navController.pageController,
          onPageChanged: (index) => navController.currentIndex.value = index,
          children: screens,
        ),
        bottomNavigationBar: CubertoBottomBar(
          key: const Key("BottomBar"),
          inactiveIconColor: _inactiveColor,
          tabStyle: CubertoTabStyle.styleNormal,
          selectedTab: navController.currentIndex.value,
          tabs: tabs,
          onTabChangedListener: (position, title, color) {
            navController.changePage(position);
          },
        ),
      ),
    );
  }
}
