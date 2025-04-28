import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_timer_countdown/flutter_timer_countdown.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:pisa/widgets/main_button.dart';

import '../../../core/constants/pisa_styles.dart';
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
                onTap: () => controller.backToRegister(),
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
                  Pinput(
                    controller: controller.optController,
                    errorPinTheme: PinTheme(
                      width: 56,
                      height: 56,
                      textStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.red,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.red),
                      ),
                    ),
                    length: 4,
                    onCompleted: (value) {
                      if (value.isNotEmpty) {
                        controller.updateOptCode(controller.optController.text);
                      }
                    },
                    defaultPinTheme: PinTheme(
                      width: 56,
                      height: 56,
                      textStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: Colors.grey),
                      ),
                    ),
                    focusedPinTheme: PinTheme(
                      width: 56,
                      height: 56,
                      textStyle: TextStyle(
                        fontSize: 20,
                        color: Colors.black,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: AppColor.secondaryColor),
                      ),
                    ),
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
                                    minutes: 1,
                                    seconds: 0,
                                  ),
                                ),
                                onEnd: () {
                                  controller.isTimeOut(false);
                                },
                              )
                            ],
                          )
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            spacing: 5,
                            children: [
                              Text('Didn\'t receive the code?'),
                              Bounceable(
                                onTap: () => controller.resendOtpCode(),
                                child: Text(
                                  'Resend code',
                                  style: TextStyle(
                                    color: AppColor.secondaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              )
                            ],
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
