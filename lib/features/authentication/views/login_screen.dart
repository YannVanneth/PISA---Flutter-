import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/login_screen_controller.dart';
import 'package:pisa/widgets/button.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:pisa/widgets/text_field.dart';

import './register_screen.dart';

class LoginScreen extends GetView<LoginScreenController> {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                SizedBox(
                  height: 60.5,
                ),
                Center(
                  child: SvgPicture.asset(
                    'assets/images/svg/PISA - Logo.svg',
                    height: 78,
                    width: 117,
                  ),
                ),
                SizedBox(
                  height: 50,
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: Column(
                    children: [
                      TextFieldWidget(
                        labelText: "Email",
                        icon: Icons.email,
                        controller: controller.emailController.value,
                      ),
                      SizedBox(height: 20),
                      TextFieldWidget(
                        labelText: "Password",
                        icon: Icons.lock,
                        controller: controller.passwordController.value,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      MainButton(
                        text: "Login",
                        onPressed: controller.accountLogin,
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      GestureDetector(
                        onTap: () {},
                        child: Text("Forgot your password?"),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              'OR',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(
                            child: Divider(
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Button(
                        onTap: () => controller.loginWithGoogle(),
                        icon: 'google.svg',
                        text: 'Sign in with Google',
                      ),
                      SizedBox(height: 10),
                      Button(
                        onTap: () => controller.loginWithFacebook(),
                        icon: 'facebook.svg',
                        text: 'Sign in with Facebook',
                      ),
                      SizedBox(height: 10),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account? "),
                          GestureDetector(
                            onTap: () {
                              // Navigate to sign up screen
                            },
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => RegisterScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Register',
                                style: TextStyle(
                                  color: Color(0xff00702D),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
