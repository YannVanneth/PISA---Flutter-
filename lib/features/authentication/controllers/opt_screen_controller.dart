import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../../../routes/app_routes.dart';
import '../../home_screen/model/user_model.dart';

class OptScreenController extends GetxController {
  final isTimeOut = false.obs;
  var optCode = '';
  var email = '';
  Map<dynamic, dynamic> data = {};

  @override
  void onInit() {
    super.onInit();
    data = Get.arguments as Map;
  }

  void updateOptCode(String value) {
    optCode = value;
  }

  void backToRegister() async {
    final response = await PisaServer().dio.post(
      '${PisaServer().baseURL}/auth/cancelRegistration',
      data: {
        'email': (Get.arguments as Map)['email'],
      },
    );

    if (response.data['isCanceled']) {
      Get.offNamed(RoutesName.register);
    }
  }

  void resendOtpCode() async {
    try {
      await PisaServer().dio.get(
            '${PisaServer().baseURL}/auth/RegisterVerifyOTP?email=y${Get.arguments['email']}',
          );
      Get.snackbar('OTP', 'OTP code has been sent to your email');
      isTimeOut(true);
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

  Future<void> verifyOtpCode() async {
    try {
      // send OTP MAIL
      PisaServer().dio.post(
        '${PisaServer().baseURL}/auth/RegisterVerifyOTP',
        data: {
          'email': (Get.arguments as Map)['email'],
        },
      );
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
