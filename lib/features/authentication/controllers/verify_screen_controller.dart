import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/pisa_server.dart';
import '../../../routes/app_routes.dart';

class VerifyScreenController extends GetxController {
  final emailText = TextEditingController().obs;
  final errorMessage = ''.obs;

  void handleSendVerificationEmail() async {
    try {} catch (e) {
      Get.snackbar('Error', 'Failed to send verification email');
    }
  }

  void navigateToOptScreen() {
    if (!validateGmail()) {
      return;
    }
    // send OTP MAIL
    PisaServer().dio.get(
        '${PisaServer().baseURL}/auth/forgotPassword?email=${emailText.value.text}');

    Future.delayed(Duration(seconds: 2)).then(
      (_) {
        Get.toNamed(
          RoutesName.otp,
          arguments: {
            'email': emailText.value.text,
            'isFromVerify': true,
          },
        );
      },
    );
  }

  bool validateGmail() {
    final email = emailText.value.text;
    if (email.isEmpty) {
      errorMessage.value = 'Please enter your email';
      return false;
    } else if (!RegExp(r'^[a-zA-Z0-9._%+-]+@gmail\.com$').hasMatch(email)) {
      errorMessage.value = 'Please enter a valid Gmail address';
      return false;
    }
    errorMessage.value = '';
    return true;
  }
}
