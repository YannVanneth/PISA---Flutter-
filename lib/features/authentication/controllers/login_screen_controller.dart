import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/pisa_server.dart';
import '../../../routes/app_routes.dart';
import '../../bottom_nav/nav_screen.dart';
import '../../home_screen/model/user_model.dart';
import 'google_authentication.dart';

class LoginScreenController extends GetxController {
  var emailController =
      TextEditingController().obs; // Rx<TextEditingController>
  var passwordController =
      TextEditingController().obs; // Rx<TextEditingController>
  var firstNameController = TextEditingController().obs;
  var lastNameController = TextEditingController().obs;
  var usernameController = TextEditingController();
  var userNameError = ''.obs;
  var passwordObsecure = true.obs; // RxBool
  var emailError = ''.obs; // RxString
  var passwordError = ''.obs; // RxString (fixed from String? .obs)
  var firstNameError = ''.obs;
  var lastNameError = ''.obs;

  void togglePasswordVisibility() {
    passwordObsecure.value = !passwordObsecure.value;
  }

  void accountLogin() {
    Get.offAll(() => NavigationBarScreen());
  }

  Future<void> loginWithGoogle() async {
    try {
      final account = await AuthService().signInWithGoogle();

      if (!account.containsKey('error')) {
        // Set up the interceptor for the Dio instance
        await PisaServer().saveToken(account['token']);
        await PisaServer().interceptor();

        final user = await PisaServer().dio.get(
          '${PisaServer().baseURL}/v1/user-profile/show/${account['user_profile_id']}',
          options: Options(headers: {
            HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
          }),
          onReceiveProgress: (count, total) {
            if (count == total) {
              Get.snackbar('Login', 'Logged in with Google');
            } else {
              LinearProgressIndicator();
            }
          },
        );

        Get.offAllNamed(RoutesName.welcomeSplashScreen, arguments: {
          'account': UserModel.fromJson(user.data),
          'fromRegistration': false,
          'firstName': user.data['first_name'],
          'loginWith': 'Google',
        });
      } else {
        Get.snackbar('Error', 'Failed to login with Google');
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  Future<void> loginWithFacebook() async {
    try {
      final account = await AuthService().signInWithFacebook();
      if (!account.containsKey('error')) {
        await PisaServer().saveToken(account['token']);

        final user = await PisaServer().dio.get(
            '${PisaServer().baseURL}/v1/user-profile/show/${account['user_profile_id']}',
            options: Options(headers: {
              HttpHeaders.authorizationHeader: 'Bearer ${PisaServer.token}',
            }));

        Get.offAllNamed(RoutesName.welcomeSplashScreen, arguments: {
          'account': UserModel.fromJson(user.data),
          'fromRegistration': false,
          'firstName': user.data['first_name'],
          'loginWith': 'Facebook',
        });

        Get.snackbar('data', user.data);
      } else {
        // Get.snackbar('Error', 'Failed to login with Facebook');
        Get.snackbar('Error', account['error']);
      }
    } catch (e) {
      Get.snackbar('Error', e.toString());
    }
  }

  bool validateEmail() {
    if (emailController.value.text.isEmpty) {
      emailError.value = "Email cannot be empty";
      return false;
    } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
        .hasMatch(emailController.value.text)) {
      emailError.value = "Enter a valid email address";
      return false;
    }
    emailError.value = ''; // Use empty string for no error
    return true;
  }

  bool validateLastName() {
    if (lastNameController.value.text.isEmpty) {
      lastNameError.value = "Last name is empty";
      return false;
    } else if (RegExp(r'^[0-9]+$').hasMatch(lastNameController.value.text)) {
      lastNameError.value = "Last name cannot be a number";
      return false;
    } else if (lastNameController.value.text.length < 2) {
      lastNameError.value = "Last name must be at least 2 characters";
      return false;
    }
    lastNameError.value = '';
    return true;
  }

  bool validateFirstName() {
    if (firstNameController.value.text.isEmpty) {
      lastNameError.value = "Last name is empty";
      return false;
    } else if (RegExp(r'^[0-9]+$').hasMatch(firstNameController.value.text)) {
      firstNameError.value = "Last name cannot be a number";
      return false;
    } else if (lastNameController.value.text.length < 2 &&
        RegExp(r'^[a-z]+$').hasMatch(firstNameController.value.text)) {
      firstNameError.value = "Last name must be at least 2 characters";
      return false;
    }
    firstNameError.value = '';
    return true;
  }

  bool validatePassword() {
    if (passwordController.value.text.isEmpty) {
      passwordError.value = "Password cannot be empty";
      return false;
    } else if (passwordController.value.text.length < 6) {
      passwordError.value = "Password must be at least 6 characters";
      return false;
    }
    passwordError.value = ''; // Use empty string for no error
    return true;
  }

  bool validateUsername() {
    if (usernameController.value.text.isEmpty) {
      userNameError.value = "Username cannot be empty";
      return false;
    } else if (usernameController.value.text.length < 3) {
      userNameError.value = "Username must be at least 3 characters";
      return false;
    }
    userNameError.value = ''; // Use empty string for no error
    return true;
  }

  void handleLogin() async {
    // Clear previous errors
    emailError.value = '';
    passwordError.value = '';

    bool isEmailValid = true;
    bool isPasswordValid = validatePassword();

    if (isEmailValid && isPasswordValid) {
      final login = await PisaServer()
          .dio
          .post('${PisaServer().baseURL}/auth/login', data: {
        'email': emailController.value.text,
        'password': passwordController.value.text,
      }, options: Options(
        validateStatus: (status) {
          if (status != 200) {
            Get.snackbar('Login', 'Invalid username or password');
            return false;
          }

          return true;
        },
      ));

      Get.snackbar('Login', login.data['message']);
      final user = await PisaServer().dio.get(
            '${PisaServer().baseURL}/v1/userProfile/${login.data['user_profile_id']}',
          );

      Future.delayed(
        Duration(milliseconds: 1500),
      ).then(
        (_) {
          Get.offAllNamed(
            RoutesName.welcomeSplashScreen,
            arguments: {
              'account': UserModel.fromJson(user.data),
              'fromRegistration': false,
              'firstName': user.data['first_name'],
              'loginWith': 'email',
            },
          );
        },
      );
    }
  }

  void navigateToForgotPassword() {
    Get.toNamed(RoutesName.verify);
  }
}
