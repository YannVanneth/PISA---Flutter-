import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../../home_screen/model/user_model.dart';

class WelcomeScreenController extends GetxController {
  final padding = 20.0.obs;
  final fromRegistration = false.obs;
  final user = 'Vanneth'.obs;
  UserModel account = UserModel();
  final loginWith = '_account'.obs;

  @override
  void onInit() {
    super.onInit();
    if (Get.arguments != null) {
      user.value = (Get.arguments as Map)['firstName'];
      account = (Get.arguments as Map)['account'];
      fromRegistration((Get.arguments as Map)['fromRegistration']);
      loginWith((Get.arguments as Map)['loginWith']);
    }
  }

  void navigateToHome() {
    final storage = FlutterSecureStorage(
      aOptions: AndroidOptions(encryptedSharedPreferences: true),
    );
    storage.write(key: 'IS_LOGIN', value: 'true');
    storage.write(key: 'USER_ACCOUNT', value: jsonEncode(account.toJson()));
    storage.write(key: 'LOGIN_WITH', value: loginWith.value);

    Future.delayed(
      Duration(seconds: 8),
    ).then((_) => Get.offNamed(RoutesName.navigation, arguments: account));
  }
}
