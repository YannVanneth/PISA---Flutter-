import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThemeController extends GetxController {
  // Observable to store theme mode
  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;

  // Get the current theme as a String for UI
  String get currentTheme =>
      themeMode.value == ThemeMode.dark ? 'Dark' : 'Light';

  // Change theme method
  void changeTheme(String theme) {
    if (theme == 'Dark') {
      themeMode.value = ThemeMode.dark;
      Get.changeThemeMode(ThemeMode.dark);
    } else {
      themeMode.value = ThemeMode.light;
      Get.changeThemeMode(ThemeMode.light);
    }
    update();
  }
}
