import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../bottom_nav/nav_screen.dart';
import '../../home_screen/views/home_view.dart';
import 'google_authentication.dart';

class LoginScreenController extends GetxController {
  final emailController = TextEditingController().obs;
  final passwordController = TextEditingController().obs;
  var passwordObsecure = true.obs;

  void togglePasswordVisibility() {
    passwordObsecure.value = !passwordObsecure.value;
  }

  void accountLogin() {
    Get.offAll(() => NavigationBarScreen());
  }

  Future<void> loginWithGoogle() async {
    try {
      final account = await AuthService().signInWithGoogle();

      if (account) {
        Get.offAll(() => HomeView());
      } else {
        Get.snackbar('Error', 'Failed to login with Google');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> loginWithFacebook() async {
    try {
      final account = await AuthService().loginWithFacebook();

      if (account) {
        Get.offAll(() => HomeView());
      } else {
        Get.snackbar('Error', 'Failed to login with Facebook');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }
}
