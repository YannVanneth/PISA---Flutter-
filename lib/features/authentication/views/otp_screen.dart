import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_otp_text_field/flutter_otp_text_field.dart';
import 'package:flutter_timer_countdown/flutter_timer_countdown.dart';
import 'package:get/get.dart';
import 'package:pisa/widgets/main_button.dart';

import '../../../core/widgets/pisa_widgets.dart';
import '../../../main.dart';
import '../controllers/opt_screen_controller.dart';

class OtpScreen extends GetView<OptScreenController> {
  const OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appController = Get.find<PISAappController>();
    return appController.isConnected.value
        ? Scaffold(
            appBar: AppBar(
              leading: Bounceable(
                onTap: controller.backToRegister,
                child: Icon(Icons.arrow_back),
              ),
              title: Text('OTP Verification'),
            ),
            body: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 40.0, vertical: 30),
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
                  Obx(
                    () => controller.isTimeOut.value
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 10,
                            children: [
                              Text('Resend code in '),
                              TimerCountdown(
                                enableDescriptions: false,
                                format: CountDownTimerFormat.minutesSeconds,
                                endTime: DateTime.now().add(
                                  Duration(
                                    days: 0,
                                    hours: 0,
                                    minutes: 5,
                                    seconds: 0,
                                  ),
                                ),
                                onEnd: () {
                                  controller.isTimeOut(false);
                                },
                              )
                            ],
                          )
                        : Bounceable(
                            onTap: () => controller.resendOtpCode(),
                            child: Text('Resend code'),
                          ),
                  ),
                  MainButton(
                    text: "Confirm",
                    onPressed: () => controller.verifyOtpCode(),
                  ),
                ],
              ),
            ),
          )
        : const PageLostConnection();
  }
}
