import 'package:flutter/material.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:get/get.dart';
import 'package:pisa/widgets/main_button.dart';

import '../controllers/opt_screen_controller.dart';

class OtpScreen extends GetView<OptScreenController> {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('OTP Verification'),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40.0, vertical: 30),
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
              handleControllers: (controllers) {
                if (controllers.isNotEmpty) {
                  final optCode =
                      controllers.map((value) => value?.text).join();

                  controller.updateOptCode(optCode);
                }
              },
            ),
            Text('Send code again'),
            MainButton(
              text: "Confirm",
              onPressed: () => controller.verifyOtpCode(),
            ),
          ],
        ),
      ),
    );
  }
}
