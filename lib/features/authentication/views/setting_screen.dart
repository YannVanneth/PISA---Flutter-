import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/controller/theme_controller.dart';
import 'package:pisa/features/settings/controller/setting_screen_controller.dart';
import 'package:pisa/translations/pisa_localizations.dart';
import 'package:pisa/widgets/setting_tile.dart';
import 'package:pisa/widgets/tile.dart';

import '../../../core/constants/pisa_styles.dart';
import '../../home_screen/model/user_model.dart';
import 'login_screen copy.dart';

class SettingsScreen extends GetView<SettingScreenController> {
  UserModel account;
  SettingsScreen({super.key, UserModel? account})
      : account = account ?? UserModel();

  @override
  Widget build(BuildContext context) {
    // Get the theme controller
    final ThemeController themeController = Get.find<ThemeController>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    // Get current locale
    final currentLocale =
        Get.locale?.languageCode == 'km' ? 'ភាសាខ្មែរ' : 'English';

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "settings_title".tr,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),

          // Profile section
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.black : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: isDarkMode
                  ? Border.all(color: Colors.grey.shade800, width: 0.5)
                  : null,
              boxShadow: isDarkMode
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColor.secondaryColor.withOpacity(0.1),
                  child: account.imageURL != null
                      ? Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            image: DecorationImage(
                              image:
                                  CachedNetworkImageProvider(account.imageURL!),
                              fit: BoxFit.cover,
                            ),
                          ),
                        )
                      : Icon(
                          Icons.person,
                          size: 36,
                          color: AppColor.secondaryColor,
                        ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // "profile_name".tr,
                        "${account.firstName} ${account.lastName}",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDarkMode
                              ? Colors.white
                              : AppColor.textSecondaryColor,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        // "profile_email".tr,
                        account.email.toString(),
                        style: TextStyle(
                          fontSize: 14,
                          color: (isDarkMode
                                  ? Colors.white
                                  : AppColor.textSecondaryColor)
                              .withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () {},
                  icon: Icon(
                    Icons.edit,
                    color: AppColor.secondaryColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 16),

          // Settings section
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: isDarkMode ? Colors.black : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: isDarkMode
                  ? Border.all(color: Colors.grey.shade800, width: 0.5)
                  : null,
              boxShadow: isDarkMode
                  ? null
                  : [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
            ),
            child: Column(
              children: [
                // Language setting
                SettingTile(
                  list: const ['English', 'ភាសាខ្មែរ'],
                  initialSelectedItem: currentLocale,
                  title: 'language'.tr,
                  icon: Icons.language,
                  onSelectionChanged: (newValue) {
                    if (newValue == 'English') {
                      PISATranslations.changeLocale(Language.english);
                    } else {
                      PISATranslations.changeLocale(Language.khmer);
                    }
                  },
                ),

                // Theme setting with GetX reactivity
                Obx(() => SettingTile(
                      list: [
                        'light_mode'.tr,
                        'dark_mode'.tr,
                      ],
                      initialSelectedItem: themeController.currentTheme,
                      title: 'theme'.tr,
                      icon: Icons.brightness_6,
                      key: UniqueKey(),
                      onSelectionChanged: (newValue) {
                        themeController.changeTheme(newValue);
                      },
                    )),

                // Information tile
                Tile(
                  title: 'change_info'.tr,
                  icon: Icons.info_outline_rounded,
                  onTap: () {
                    // Handle change information action
                    Get.snackbar(
                      'change_info'.tr,
                      'Feature coming soon!',
                      snackPosition: SnackPosition.BOTTOM,
                    );
                  },
                ),

                // Logout tile
                Tile(
                  title: 'logout'.tr,
                  icon: Icons.logout_rounded,
                  onTap: () {
                    // Show confirmation dialog
                    Get.dialog(
                      AlertDialog(
                        title: Text('logout'.tr),
                        content: Text('logout_confirm'.tr),
                        actions: [
                          TextButton(
                            onPressed: () => Get.back(),
                            child: Text('cancel'.tr),
                          ),
                          TextButton(
                            onPressed: () {
                              Get.back();
                              Get.offAll(() => const LoginScreen());
                            },
                            child: Text(
                              'logout'.tr,
                              style: const TextStyle(color: Colors.red),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const Spacer(),
        ],
      ),
    );
  }
}
