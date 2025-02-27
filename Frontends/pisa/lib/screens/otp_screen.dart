import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "Verification Code",
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          OtpTextField(
            borderColor: Colors.green,
            borderWidth: 1,
            showFieldAsBox: true,
          ),
          Text('Send code again'),
        ],
      ),
    );
  }
}
