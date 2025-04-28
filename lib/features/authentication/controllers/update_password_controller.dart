import 'dart:convert';
import 'dart:io';

import 'package:animate_do/animate_do.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:get/get.dart';
import 'package:pisa/routes/app_routes.dart';

import '../../../core/constants/pisa_server.dart';
import '../../bottom_nav/controller/nav_controller.dart';
import '../../home_screen/model/user_model.dart';

class UpdatePasswordController extends GetxController {
  final passwordController = TextEditingController().obs;
  final confirmPasswordController = TextEditingController().obs;
  final errorMessage = ''.obs;
  final errorMessageConfirm = ''.obs;
  final account = UserModel().obs;

  @override
  void onInit() {
    account.value = Get.arguments['account'] as UserModel;
    super.onInit();
  }

  bool validatePassword() {
    if (passwordController.value.text.isEmpty) {
      errorMessage('Please enter your password');
      return false;
    } else if (confirmPasswordController.value.text.isEmpty) {
      errorMessage('Please confirm your password');
      return false;
    } else if (passwordController.value.text !=
        confirmPasswordController.value.text) {
      errorMessage('Passwords do not match');
      return false;
    }
    errorMessage('');
    return true;
  }

  bool validateConfirmPassword() {
    if (passwordController.value.text.isEmpty) {
      errorMessageConfirm('Please enter your password');
      return false;
    } else if (confirmPasswordController.value.text.isEmpty) {
      errorMessageConfirm('Please confirm your password');
      return false;
    } else if (passwordController.value.text !=
        confirmPasswordController.value.text) {
      errorMessageConfirm('Passwords do not match');
      return false;
    }

    errorMessageConfirm('');
    return true;
  }

  void navigateToLoginScreen() {
    Get.offAllNamed(RoutesName.login);
  }

  void handleUpdatePassword() async {
    try {
      if (!validatePassword() || !validateConfirmPassword()) {
        return;
      }
      final response = await PisaServer().dio.post(
        '${PisaServer().baseURL}/v1/user-profile/update/${account.value.userProfileId}',
        options: Options(headers: {
          HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
        }),
        data: {'password': passwordController.value.text},
      );

      if (response.statusCode == 200) {
        if (!Get.isRegistered<NavController>()) {
          final nav = Get.find<NavController>();

          nav.account.value = UserModel.fromJson(response.data['data']);
          nav.account.refresh();
          final storage = FlutterSecureStorage();
          storage.write(
            key: 'USER_ACCOUNT',
            value:
                jsonEncode(UserModel.fromJson(response.data['data']).toJson()),
          );
        }

        Get.dialog(
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                CupertinoIcons.check_mark_circled_solid,
                size: 100,
                color: Colors.green,
              ).elasticInDown(),
            ],
          ),
          barrierDismissible: true,
          useSafeArea: true,
        );

        navigateToLoginScreen();
      }
    } catch (e) {
      print(e);
    }
  }
}
