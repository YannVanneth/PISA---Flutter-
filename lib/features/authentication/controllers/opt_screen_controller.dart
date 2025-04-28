import 'dart:io';

import 'package:dio/dio.dart';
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
  var optController = TextEditingController();
  var isFromVerify = false.obs;

  @override
  void onInit() {
    super.onInit();
    data = Get.arguments as Map;
    email = data['email'];
    isFromVerify.value = data['isFromVerify'] ?? false;
  }

  void updateOptCode(String value) {
    optCode = value;
  }

  Future<bool> validateOptCode() async {
    final response = await PisaServer().dio.post(
          '${PisaServer().baseURL}/auth/verifyOTP',
          data: {'email': email, 'otp_code': optCode},
          options: Options(
            headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            },
            validateStatus: (status) {
              if (status != 200) {
                return false;
              }
              return true;
            },
          ),
        );

    if (optCode.isEmpty) {
      Get.snackbar('Error', 'Please enter the OTP code');
      return false;
    } else if (optCode.length < 4) {
      Get.snackbar('Error', 'OTP code must be 4 digits');
      return false;
    } else if (!response.data['is_valid']) {
      return false;
    }
    return true;
  }

  void backToRegister() async {
    try {
      final response = await PisaServer().dio.post(
        '${PisaServer().baseURL}/auth/cancelRegistration',
        data: {
          'email': (Get.arguments as Map)['email'],
        },
      );

      if (response.data['isCanceled'] && !isFromVerify.value) {
        Get.offNamed(RoutesName.register);
      } else {
        Get.offNamed(RoutesName.verify);
      }
    } catch (e) {
      print(e);
    }
  }

  void resendOtpCode() async {
    try {
      if (isFromVerify.value) {
        await PisaServer().dio.get(
              '${PisaServer().baseURL}/auth/forgotPassword?email=${Get.arguments['email']}&isResend=true',
              options: Options(headers: {
                HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
              }),
            );
      } else {
        await PisaServer().dio.get(
              '${PisaServer().baseURL}/auth/RegisterVerifyOTP?email=${Get.arguments['email']}&isResend=true',
              options: Options(headers: {
                HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
              }),
            );
      }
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
      final response =
          await PisaServer().dio.get('${PisaServer().baseURL}/auth/verifyOTP',
              queryParameters: {
                'email': email,
                'otp_code': optCode,
              },
              options: Options(
                headers: {
                  HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
                },
                validateStatus: (status) {
                  if (status != 200) {
                    return false;
                  }
                  return true;
                },
              ));

      if (response.data['is_valid']) {
        Get.snackbar(
          'OTP',
          'your code is Correct',
          backgroundColor: Colors.green,
          colorText: Colors.white,
          duration: Duration(seconds: 10),
          messageText: Text(
            'your code is Correct',
            style: TextStyle(color: Colors.white),
          ),
        );

        if (!isFromVerify.value) {
          Get.offAllNamed(RoutesName.welcomeSplashScreen, arguments: {
            'account': UserModel.fromJson(response.data['user']),
            'fromRegistration': true,
            'firstName': (Get.arguments as Map)['firstName'],
            'loginWith': 'email',
          });
        } else {

          PisaServer().saveToken(Get.arguments['token']);

          Get.offAllNamed(RoutesName.updatePassword, arguments: {
            'account': UserModel.fromJson(response.data['user']),
          });


        }
      } else {
        Get.snackbar(
          'OTP',
          'your code is Incorrect',
          backgroundColor: Colors.red,
          colorText: Colors.white,
          duration: Duration(seconds: 10),
          messageText: Text(
            'your code is Incorrect',
            style: TextStyle(color: Colors.white),
          ),
        );
      }
    } catch (e) {
      Get.snackbar(
        'Invalid OTP',
        'Please enter a valid OTP code',
        backgroundColor: Colors.red,
        colorText: Colors.white,
        duration: Duration(seconds: 10),
        messageText: Text(
          'Please enter a valid OTP code',
          style: TextStyle(color: Colors.white),
        ),
      );
    }
  }
}
