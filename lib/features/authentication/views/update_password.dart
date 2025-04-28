import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/update_password_controller.dart';

import '../../../core/constants/pisa_styles.dart';
import '../../../widgets/main_button.dart';
import '../../../widgets/pisa_text_field.dart';

class UpdatePassword extends GetView<UpdatePasswordController> {
  const UpdatePassword({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        appBar: AppBar(
          title: const Text("Change Information"),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 24),
          child: Column(
            spacing: 30,
            children: [
              Column(
                spacing: 5,
                children:[
                    Text("Create new password", style: TextStyle(color: AppColor.secondaryColor, fontSize: 18)),
                    Text("This password should be difference from the previous password."),
                ]
              ),
              Column(
                spacing: 5,
                children: [
                  PisaTextField(
                    onChanged: (p0) => controller.validatePassword(),
                    errorText: controller.errorMessage.value,
                    controller: controller.passwordController.value,
                    icon: Icons.person,
                    labelText: "New Password",
                  ),
                  PisaTextField(
                    onChanged: (p0) => controller.validateConfirmPassword(),
                    errorText: controller.errorMessageConfirm.value,
                    controller: controller.confirmPasswordController.value,
                    icon: Icons.person,
                    labelText: "Comfirm Password",
                  ),
                  MainButton(
                    text: "Update",
                    onPressed: controller.handleUpdatePassword,
                  ),
                  MainButton(
                    text: "Cancel",
                    onPressed: controller.navigateToLoginScreen,
                    backgroundColor: Colors.grey,
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
