import 'package:avatar_stack/avatar_stack.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/login_screen_controller.dart';
import 'package:pisa/widgets/button.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:pisa/widgets/pisa_text_field.dart';
import './register_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoginScreenController controller = Get.find<LoginScreenController>();
    final formKey = GlobalKey<FormState>();
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 60.5),
              Center(
                child: isDarkMode
                    ? SvgPicture.asset(
                        'assets/images/svg/pisa_logo_dark.svg',
                        height: 78,
                        width: 117,
                      )
                    : SvgPicture.asset(
                        'assets/images/svg/PISA - Logo.svg',
                        height: 78,
                        width: 117,
                      ),
              ),
              SizedBox(height: 50),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Obx(
                        () => PisaTextField(
                          labelText: "Email or Username",
                          icon: Icons.alternate_email,
                          controller: controller.emailController.value,
                          errorText: controller.emailError.value,
                          onChanged: (val) => controller.validateEmail(),
                        ),
                      ),
                      SizedBox(height: 20),
                      Obx(() => PisaTextField(
                            labelText: "Password",
                            icon: Icons.lock,
                            controller: controller.passwordController.value,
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
                          )),
                      SizedBox(height: 20),
                      MainButton(
                        text: "Login",
                        onPressed: controller.handleLogin,
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {},
                        child: Text("Forgot your password?"),
                      ),
                      SizedBox(height: 20),
                      Row(
                        children: [
                          Expanded(child: Divider(color: Colors.grey)),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              'OR',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ),
                          Expanded(child: Divider(color: Colors.grey)),
                        ],
                      ),
                      SizedBox(height: 20),
                      // Bounceable(
                      //   onTap: controller.loginWithGoogle,
                      //   child: Button(
                      //     onTap: controller.loginWithGoogle,
                      //     icon: 'google.svg',
                      //     text: 'Sign in with Google',
                      //   ),
                      // ),
                      // SizedBox(height: 10),
                      // Button(
                      //   onTap: controller.loginWithFacebook,
                      //   icon: 'facebook.svg',
                      //   text: 'Sign in with Facebook',
                      // ),
                      Text("Countinue with"),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        spacing: 20,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Bounceable(
                            onTap: controller.loginWithGoogle,
                            child: SvgPicture.asset(
                              './assets/images/svg/google.svg',
                              height: 50,
                            ),
                          ),
                          Bounceable(
                            onTap: controller.loginWithFacebook,
                            child: SvgPicture.asset(
                              './assets/images/svg/facebook.svg',
                              height: 60,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Don't have an account? "),
                          GestureDetector(
                            onTap: () => Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => RegisterScreen(),
                              ),
                            ),
                            child: Text(
                              'Register',
                              style: TextStyle(
                                  color: Color(0xff00702D),
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
