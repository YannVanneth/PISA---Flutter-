import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/register_Screen_controller.dart';
import 'package:pisa/main.dart';
import 'package:pisa/widgets/pisa_text_field.dart';

import '../../../core/constants/pisa_styles.dart';
import '../../../core/widgets/pisa_widgets.dart';
import '../../../widgets/main_button.dart';

class RegisterScreen extends GetView<RegisterScreenController> {
  RegisterScreen({super.key});
  final formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    final appController = Get.find<PISAappController>();
    return appController.isConnected.value
        ? Scaffold(
            appBar: AppBar(
              title: Text('Register'),
            ),
            body: GetX(
              init: controller,
              builder: (_) => Form(
                key: formKey,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20.0,
                      vertical: 26,
                    ),
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 20,
                        children: [
                          GestureDetector(
                            onTap: controller.handleImagePicker,
                            child: Container(
                              width: 120,
                              height: 120,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.grey.shade100,
                                border: Border.all(
                                    color: Colors.grey.shade300, width: 1),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.08),
                                    blurRadius: 10,
                                    spreadRadius: 1,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Stack(
                                children: [
                                  Center(
                                    child: controller
                                            .userProfileImage.value.path.isEmpty
                                        ? Icon(
                                            Icons.person,
                                            size: 50,
                                            color: Colors.grey.shade600,
                                          )
                                        : ClipOval(
                                            child: Image.file(
                                              File(controller
                                                  .userProfileImage.value.path),
                                              fit: BoxFit.cover,
                                              width: 120,
                                              height: 120,
                                            ),
                                          ),
                                  ),
                                  if (controller
                                      .userProfileImage.value.path.isEmpty)
                                    Positioned(
                                      bottom: 0,
                                      right: 0,
                                      child: Container(
                                        padding: EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color: AppColor.tertiaryColor,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: Colors.white, width: 2),
                                        ),
                                        child: Icon(
                                          Icons.add,
                                          size: 18,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                          Column(
                            spacing: 5,
                            children: [
                              PisaTextField(
                                icon: Icons.person,
                                labelText: "First Name",
                                controller: controller.firstNameController,
                                errorText: controller.firstNameError.value,
                                onChanged: (val) =>
                                    controller.validateFirstName(),
                              ),
                              PisaTextField(
                                icon: Icons.person,
                                labelText: "Last Name",
                                controller: controller.lastNameController,
                                errorText: controller.lastNameError.value,
                                onChanged: (val) =>
                                    controller.validateLastName(),
                              ),
                              PisaTextField(
                                labelText: "Email",
                                icon: Icons.email,
                                controller: controller.emailController,
                                errorText: controller.emailError.value,
                                onChanged: (val) => controller.validateEmail(),
                              ),
                              PisaTextField(
                                labelText: "Password",
                                icon: Icons.lock,
                                controller: controller.passwordController,
                                errorText: controller.passwordError.value,
                                obscureText: controller.passwordObsecure.value,
                                onChanged: (val) =>
                                    controller.validatePassword(),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    controller.passwordObsecure.value
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                  onPressed:
                                      controller.togglePasswordVisibility,
                                ),
                              ),
                              PisaTextField(
                                icon: Icons.lock,
                                labelText: "Re-type Password",
                                controller:
                                    controller.confirmPasswordController,
                                errorText:
                                    controller.confirmPasswordError.value,
                                obscureText: controller.passwordObsecure.value,
                                onChanged: (val) =>
                                    controller.validateConfirmPassword(),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    controller.passwordObsecure.value
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.grey,
                                  ),
                                  onPressed:
                                      controller.togglePasswordVisibility,
                                ),
                              ),
                            ],
                          ),
                          MainButton(
                              text: "Register",
                              onPressed: () async {
                                Get.snackbar("Clicked", "Clicked");
                                await controller.registerHandle();
                              }),
                          Row(
                            spacing: 10,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already have an account?"),
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Text(
                                  "Login",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff00702D),
                                  ),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          )
        : const PageLostConnection();
  }
}
