import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/storage/secure_storage_service.dart';
import 'package:pisa/core/translations/app_translations.dart';

class ThemeController extends GetxController {
  final Rx<ThemeMode> themeMode = ThemeMode.light.obs;
  final Rx<Locale> locale = AppLanguage.english.locale.obs;

  bool get isDarkMode => themeMode.value == ThemeMode.dark;
  bool get isKhmer => locale.value.languageCode == 'km';

  Future<void> loadPreferences() async {
    final savedTheme =
        await SecureStorageService.instance.read(StorageKeys.themeMode);
    if (savedTheme == 'dark') {
      themeMode.value = ThemeMode.dark;
    } else if (savedTheme == 'light') {
      themeMode.value = ThemeMode.light;
    }

    final savedLocale =
        await SecureStorageService.instance.read(StorageKeys.locale);
    if (savedLocale == 'km') {
      locale.value = AppLanguage.khmer.locale;
      AppTranslations.currentLocale = AppLanguage.khmer.locale;
    } else {
      locale.value = AppLanguage.english.locale;
      AppTranslations.currentLocale = AppLanguage.english.locale;
    }
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    themeMode.value = mode;
    Get.changeThemeMode(mode);
    await SecureStorageService.instance.write(
      StorageKeys.themeMode,
      mode == ThemeMode.dark ? 'dark' : 'light',
    );
  }

  Future<void> toggleTheme() =>
      setThemeMode(isDarkMode ? ThemeMode.light : ThemeMode.dark);

  Future<void> changeLanguage(AppLanguage language) async {
    locale.value = language.locale;
    AppTranslations.currentLocale = language.locale;
    Get.updateLocale(language.locale);
    await SecureStorageService.instance.write(
      StorageKeys.locale,
      language.locale.languageCode,
    );
  }
}
