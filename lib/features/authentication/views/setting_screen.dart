import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/controller/theme_controller.dart';
import 'package:pisa/features/authentication/views/login_screen.dart';
import 'package:pisa/widgets/setting_tile.dart';
import 'package:pisa/widgets/tile.dart';

class SettingsScreen extends GetView {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the theme controller
    final ThemeController themeController = Get.find<ThemeController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Language setting
          SettingTile(
            list: const ['English', 'ភាសាខ្មែរ'],
            initialSelectedItem: 'English',
            title: 'Language',
            icon: Icons.language,
          ),

          // Theme setting with GetX reactivity
          Obx(() => SettingTile(
                initialSelectedItem: themeController.currentTheme,

                title: 'Theme',
                key: UniqueKey(),
                onSelectionChanged: (newValue) {
                  themeController.changeTheme(newValue);
                },
                // },
              )),

          const Tile(),
          const Spacer(),
          GestureDetector(
            onTap: () {
              Get.offAll(
                () => LoginScreen(),
              ); // Replaces the current screen
            },
            child: const Text(
              "Logout",
              style: TextStyle(color: Colors.red),
            ),
          ),
          SizedBox(
            height: 34,
          )
        ],
      ),
    );
  }
}
