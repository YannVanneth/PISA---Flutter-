import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../authentication/views/setting_screen.dart';
import '../../chat/chat_screen.dart';
import '../../favorite_screen/favorite_screen.dart';
import '../../home_screen/model/user_model.dart';
import '../../notification/utils/pusher_service.dart';
import '../../home_screen/views/home_view.dart';

class NavController extends GetxController {
  RxInt currentIndex = 0.obs;
  late PageController pageController;
  final Rx<UserModel> account = UserModel().obs;

  List<Widget> screen = [

  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: currentIndex.value);
    loadAccountInfo(Get.arguments ?? UserModel());
    PusherService().initializePusher();
    PusherService().pusher.subscribe(channelName: 'pisa-users');
    PusherService()
        .pusher
        .subscribe(channelName: 'pisa-users.${account.value.userProfileId}');
    screen = [
      HomeView(
        account: account.value,
      ),
      FavoriteScreen(
        account: account.value,
      ),
      ChatScreen(),
      SettingsScreen(
        account: account.value,
      ),
    ];
  }

  void changePage(int index) {
    currentIndex.value = index;
    pageController.animateToPage(
      index,
      duration: Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  void loadAccountInfo(UserModel model) {
    if (model.userProfileId != null) {
      account(model);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }
}
