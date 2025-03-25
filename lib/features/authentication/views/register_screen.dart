import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/register_Screen_controller.dart';
import 'package:pisa/main.dart';
import 'package:pisa/widgets/pisa_image_picker.dart';
import 'package:pisa/widgets/pisa_text_field.dart';

import '../../../core/widgets/pisa_widgets.dart';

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
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: SingleChildScrollView(
                      child: Column(
                        spacing: 20,
                        children: [
                          PisaImagePicker(),
                          PisaTextField(
                            icon: Icons.person,
                            labelText: "First Name",
                            controller: controller.firstNameController,
                            errorText: controller.firstNameError.value,
                            onChanged: (val) => controller.validateFirstName(),
                          ),
                          PisaTextField(
                            icon: Icons.person,
                            labelText: "Last Name",
                            controller: controller.lastNameController,
                            errorText: controller.lastNameError.value,
                            onChanged: (val) => controller.validateLastName(),
                          ),
                          PisaTextField(
                            labelText: "Email or Phone Number",
                            icon: Icons.email,
                            controller: controller.emailController,
                            errorText: controller.emailError.value,
                            onChanged: (val) => controller.validateEmail(),
                          ),
                          PisaTextField(
                            icon: Icons.alternate_email,
                            labelText: "Username",
                            controller: controller.usernameController,
                            errorText: controller.userNameError.value,
                            onChanged: (p0) => controller.validateUsername(),
                          ),
                          PisaTextField(
                            labelText: "Password",
                            icon: Icons.lock,
                            controller: controller.passwordController,
                            errorText: controller.passwordError.value,
                            obscureText: controller.passwordObsecure.value,
                            onChanged: (val) => controller.validatePassword(),
                            suffixIcon: IconButton(
                              icon: Icon(
                                controller.passwordObsecure.value
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey,
                              ),
                              onPressed: controller.togglePasswordVisibility,
                            ),
                          ),
                          PisaTextField(
                            icon: Icons.lock,
                            labelText: "Re-type Password",
                            controller: controller.confirmPasswordController,
                            errorText: controller.confirmPasswordError.value,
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
                              onPressed: controller.togglePasswordVisibility,
                            ),
                          ),
                          BouncingWidget(
                            scaleFactor: .4,
                            duration: Duration(milliseconds: 10),
                            onPressed: controller.registerHandle,
                            child: Container(
                              height: 50,
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.0),
                                color: Color(0xff00702D),
                              ),
                              child: Center(
                                child: Text(
                                  'Register',
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text("Already have an account?"),
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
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
