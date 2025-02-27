import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pisa/components/main_button.dart';
import 'package:pisa/components/text_field.dart';
import 'package:pisa/screens/otp_screen.dart';

class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            SvgPicture.asset('assets/images/svg/PISA - Logo.svg', height: 50),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          spacing: 30,
          children: [
            Text(
              "Enter the code sent to your email",
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            Text("We will send an OTP code Verication to you"),
            TextFieldWidget(
                labeltext: "Enter your email or phone number",
                icon: Icons.email),
            MainButton(
              text: "OK",
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OtpScreen(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
