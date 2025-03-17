import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  // Observable to store theme mode
  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  // Get the current theme as a String for UI
  String get currentTheme =>
      themeMode.value == ThemeMode.dark ? 'dark_mode'.tr : 'light_mode'.tr;

  // Change theme method
  void changeTheme(String theme) {
    if (theme == 'Dark' || theme == 'dark_mode'.tr) {
      themeMode.value = ThemeMode.dark;
      Get.changeThemeMode(ThemeMode.dark);
    } else {
      themeMode.value = ThemeMode.light;
      Get.changeThemeMode(ThemeMode.light);
    }
    update();
  }

  // Toggle theme method
  void toggleTheme() {
    final newTheme =
        themeMode.value == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    themeMode.value = newTheme;
    Get.changeThemeMode(newTheme);
    update();
  }

  // Check if dark mode is active
  bool get isDarkMode => themeMode.value == ThemeMode.dark;
}
