import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/features/home_screen/views/home_view.dart';
import 'package:pisa/widgets/button.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:pisa/widgets/pisa_text_field.dart';

// import './create_new_password.dart';
import '../controllers/google_authentication.dart';
import './register_screen.dart';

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
                    PisaTextField(
                        labelText: "Username", icon: Icons.alternate_email),
                    SizedBox(height: 20),
                    PisaTextField(labelText: "Password", icon: Icons.lock),
                    SizedBox(
                      height: 20,
                    ),
                    MainButton(
                      text: "Login",
                      onPressed: () => Get.off(HomeView()),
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
                    Bounceable(
                      onTap: () {},
                      child: Button(
                        onTap: () async {
                          final account =
                              await AuthService().signInWithGoogle();
                          if (!account) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(account.toString())),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content:
                                      Text('Sign-in failed or was cancelled')),
                            );
                          }
                        },
                        icon: 'google.svg',
                        text: 'Sign in with Google',
                      ),
                    ),
                    SizedBox(height: 10),
                    Button(
                      onTap: () {},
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
