import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pisa/widgets/pisa_image_picker.dart';
import 'package:pisa/widgets/pisa_text_field.dart';

import './verify_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Register'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              PisaImagePicker(),
              PisaTextField(
                icon: Icons.person,
                labelText: "First Name",
              ),
              PisaTextField(
                icon: Icons.person,
                labelText: "Last Name",
              ),
              PisaTextField(
                icon: Icons.email,
                labelText: "Email or Phone Number ",
              ),
              PisaTextField(
                icon: Icons.alternate_email,
                labelText: "Username",
              ),
              PisaTextField(
                icon: Icons.lock,
                labelText: "Password",
              ),
              PisaTextField(
                icon: Icons.lock,
                labelText: "Re-type Password",
              ),
              BouncingWidget(
                scaleFactor: .4,
                duration: Duration(milliseconds: 10),
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VerifyScreen(),
                      ));
                },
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
    );
  }
}
