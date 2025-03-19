import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../../../routes/app_routes.dart';
import '../../home_screen/model/user_model.dart';

class OptScreenController extends GetxController {
  // final isTimeOut = true.obs;
  var optCode = '';
  var email = '';

  @override
  void onInit() {
    super.onInit();
    email = (Get.arguments as Map)['email'];
  }

  void updateOptCode(String value) {
    optCode = value;
  }

  Future<void> verifyOtpCode() async {
    try {
      // if (email.value.isNotEmpty) {
      final response = await PisaServer().dio.post(
          '${PisaServer().baseURL}/auth/verifyOTP',
          data: {'email': email, 'otp_code': optCode});

      if (response.data['isValid']) {
        Get.snackbar('OTP', 'your code is Correct');

        Get.offAllNamed(RoutesName.welcomeSplashScreen, arguments: {
          'account': UserModel.fromJson(response.data['user']),
          'fromRegistration': true,
          'firstName': (Get.arguments as Map)['firstName'],
        });
      } else {
        Get.snackbar('OTP', 'your code is Incorrect');
      }
      // }
    } catch (e) {
      Get.snackbar(
        'error',
        e.toString(),
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 10),
        messageText: Text(
          e.toString(),
          style: TextStyle(color: Colors.white),
        ),
      );
    }
  }
}
