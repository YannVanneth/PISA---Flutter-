import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../home_screen/model/user_model.dart';

class SplashScreenController extends GetxController {
  final isLogin = false.obs;

  @override
  void onInit() {
    super.onInit();
    checkLogin();
  }

  void navigateToNextScreen() async {
    if (isLogin.value) {
      final storage = FlutterSecureStorage(
        aOptions: AndroidOptions(encryptedSharedPreferences: true),
      );

      final account = UserModel.fromJson(
          jsonDecode(await storage.read(key: 'USER_ACCOUNT') ?? '{}'));

      Get.offNamed(RoutesName.welcomeSplashScreen, arguments: {
        'fromRegistration': false,
        'firstName': account.firstName,
        'account': account,
        'loginWith': await storage.read(key: 'LOGIN_WITH'),
      });
    } else {
      Get.offAllNamed(RoutesName.boardingone);
    }
  }

  void checkLogin() {
    final storage = FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );
    storage.read(key: 'IS_LOGIN').then((value) {
      if (value == 'true') {
        isLogin.value = true;
      } else {
        isLogin.value = false;
      }
    });
  }
}
