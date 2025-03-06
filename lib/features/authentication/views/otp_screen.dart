import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:smart_auth/smart_auth.dart';

class OtpScreen extends StatelessWidget {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final smartAuth = SmartAuth.instance;
    return Scaffold(
      appBar: AppBar(
        title: Text('OTP Verification'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          spacing: 20,
          children: [
            Text(
              "Verification Code",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            OtpTextField(
              borderColor: Colors.red,
              borderWidth: 2,
              showFieldAsBox: true,
            ),
            Text('Send code again'),
            MainButton(
              text: "Confirm",
              onPressed: () async {},
            ),
          ],
        ),
      ),
    );
  }
}
