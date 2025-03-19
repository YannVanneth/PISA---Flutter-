import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_server.dart';

import '../../../routes/app_routes.dart';

class RegisterScreenController extends GetxController {
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var firstNameController = TextEditingController();
  var lastNameController = TextEditingController();
  var usernameController = TextEditingController();
  var userNameError = ''.obs;
  var passwordObsecure = true.obs;
  var emailError = ''.obs;
  var passwordError = ''.obs;
  var firstNameError = ''.obs;
  var lastNameError = ''.obs;

  void togglePasswordVisibility() {
    passwordObsecure.value = !passwordObsecure.value;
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

    emailError.value = '';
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
      firstNameError.value = "Last name is empty";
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

  var confirmPasswordController = TextEditingController();
  var confirmPasswordError = ''.obs;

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

  bool validateConfirmPassword() {
    if (confirmPasswordController.value.text.isEmpty) {
      confirmPasswordError.value = "Confirm password cannot be empty";
      return false;
    } else if (passwordController.value.text.length < 6) {
      passwordError.value = "Password must be at least 6 characters";
      return false;
    } else if (confirmPasswordController.value.text !=
        passwordController.value.text) {
      confirmPasswordError.value = "Passwords do not match";
      return false;
    }
    confirmPasswordError.value = ''; // Use empty string for no error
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

  void registerHandle() async {
    // Clear previous errors
    emailError.value = '';
    passwordError.value = '';
    firstNameError.value = '';
    lastNameError.value = '';
    userNameError.value = '';

    bool isEmailValid = validateEmail();
    bool isPasswordValid = validatePassword();
    bool isFirstNameValid = validateFirstName();
    bool isLastNameValid = validateLastName();
    bool isUsernameValid = validateUsername();

    if (isEmailValid &&
        isPasswordValid &&
        isFirstNameValid &&
        isLastNameValid &&
        isUsernameValid) {
      final login = await PisaServer().dio.post(
        '${PisaServer().baseURL}/auth/register',
        data: {
          'username': usernameController.text,
          'email': emailController.text,
          'first_name': firstNameController.text,
          'last_name': lastNameController.text,
          'password': passwordController.text,
        },
      );

      if (login.data['register_status']) {
        Get.snackbar(
          'Success',
          duration: Duration(seconds: 2),
          login.data['message'],
          backgroundColor: Colors.green,
          messageText: Text(
            login.data['message'],
            style: TextStyle(color: Colors.white),
          ),
        );

        // send OTP MAIL
        PisaServer()
            .dio
            .post('${PisaServer().baseURL}/auth/RegisterVerifyOTP', data: {
          'email': emailController.text,
        });

        Future.delayed(Duration(seconds: 2)).then(
          (_) {
            Get.toNamed(
              RoutesName.otp,
              arguments: {
                'email': emailController.text,
                'firstName': firstNameController.text,
              },
            );
          },
        );
      } else {
        Get.snackbar(
          'Error',
          login.data['message'],
          duration: Duration(seconds: 2),
          backgroundColor: Colors.red[700],
          colorText: Colors.white,
          messageText: Text(
            login.data['error'],
            style: TextStyle(color: Colors.white),
          ),
        );
      }
    }
  }
}
