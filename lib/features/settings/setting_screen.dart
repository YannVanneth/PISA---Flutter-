import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/translations/pisa_localizations.dart';

import 'controller/setting_screen_controller.dart';

class SettingScreen extends GetView<SettingScreenController> {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var count = controller.count.value;
    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        backgroundColor: Colors.white,
        appBar: _appBar(),
        body: SafeArea(
          child: _body(),
        ),
      ),
    );
  }

  PreferredSize _appBar() {
    var count = controller.count.value;

    Widget hero() {
      return Container(
        width: Get.width,
        color: Colors.blue,
        child: CachedNetworkImage(
          imageUrl:
              'https://i.pinimg.com/736x/20/49/03/2049038aa51909d68b1c8f3eb9ea7887.jpg',
          fit: BoxFit.cover,
        ),
      );
    }

    Widget heroTitle() {
      return Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.3),
          ),
          child: Column(
            spacing: 10,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                spacing: 10,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundImage: CachedNetworkImageProvider(
                        'https://i.pinimg.com/736x/20/49/03/2049038aa51909d68b1c8f3eb9ea7887.jpg'),
                  ),
                  Text(
                    'Arunny Boupha',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Text(
                'ArunnyBoupha@gmail.com',
                style: TextStyle(color: Colors.white, fontSize: 14),
              ),
            ],
          ),
        ),
      );
    }

    return PreferredSize(
      preferredSize: Size(Get.width, Get.height * 0.35),
      child: Stack(
        children: [
          hero(),
          heroTitle(),
        ],
      ),
    );
  }

  Widget _body() {
    Widget itemlist() {
      return Row(
        children: [],
      );
    }

    return Container(
      padding: EdgeInsets.symmetric(vertical: 10),
      child: Column(
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.privacy_tip),
            ),
            title: Text(
              'Setting_Security&Privacy'.tr,
              style: TextStyle(
                color: Get.theme.textTheme.labelMedium!.color,
                fontSize: Get.theme.textTheme.labelMedium!.fontSize,
              ),
            ),
          ),
          ListTile(
            onTap: controller.changeLanguage,
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.language),
            ),
            title: Text('Setting_language'.tr),
            trailing: SizedBox(
              height: 32,
              width: 52,
              child: CachedNetworkImage(
                  imageUrl: PISATranslations.locale == Language.english.lang
                      ? controller.engLanguageURL
                      : controller.kmLanguageURL),
            ),
          ),
          ListTile(
            onTap: controller.changeTheme,
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.dark_mode,
              ),
            ),
            title: Text('Setting_theme'.tr),
            trailing: Text(
              controller.isDarkMode.value ? 'Dark' : 'Light',
            ),
          ),
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(Icons.support),
            ),
            title: Text('Setting_Help&Support'.tr),
          ),
          SizedBox(
            height: 30,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Setting_logout".tr,
                style: TextStyle(color: Colors.red, fontSize: 16),
              ),
            ],
          )
        ],
      ),
    );
  }
}
