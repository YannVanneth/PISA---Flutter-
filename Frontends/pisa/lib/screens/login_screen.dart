import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:pisa/widgets/button.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:pisa/widgets/text_field.dart';
import 'package:pisa/screens/create_new_password.dart';
import 'package:pisa/screens/register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();

  TextEditingController passwordController = TextEditingController();

  var passwordObsecure = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                    TextFieldWidget(labeltext: "Email", icon: Icons.email),
                    SizedBox(height: 20),
                    TextFieldWidget(labeltext: "Password", icon: Icons.lock),
                    SizedBox(
                      height: 20,
                    ),
                    MainButton(
                      text: "Login",
                      onPressed: () {
                        print(passwordController.text);
                        print(emailController.text);
                      },
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    GestureDetector(
                      onTap: () {
                        // Navigate to forgot password scree
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateNewPassword(),
                            ));
                      },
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
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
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
                      icon: 'google.svg',
                      text: 'Sign in with Google',
                    ),
                    SizedBox(height: 10),
                    Button(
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
    );
  }
}
