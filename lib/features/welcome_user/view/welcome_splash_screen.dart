import 'package:animate_do/animate_do.dart';
import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pisa/features/welcome_user/controller/welcome_screen_controller.dart';
import 'package:pretty_animated_text/pretty_animated_text.dart';

class WelcomeSplashScreen extends GetView<WelcomeScreenController> {
  const WelcomeSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetX(
      init: controller,
      builder: (_) => Scaffold(
        body: FlutterSplashScreen(
          splashScreenBody: Container(
            width: Get.width,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(
                  horizontal: controller.padding.value, vertical: 80),
              child: Column(
                spacing: 15,
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (controller.fromRegistration.value)
                    ChimeBellText(
                      text: 'ការផ្ទៀងផ្ទាត់ ជោគជ័យ',
                      duration: const Duration(seconds: 2),
                      type: AnimationType.word,
                      textStyle: GoogleFonts.bayon(
                        color: Colors.white,
                        fontSize: 38,
                        // color: Colors.green,
                        fontWeight: FontWeight.w500,
                      ),
                    ).elasticIn(
                      duration: const Duration(seconds: 2),
                    ),
                  ChimeBellText(
                    text: 'សួស្តី! ${controller.user.value}',
                    duration: const Duration(seconds: 2),
                    type: AnimationType.word,
                    textStyle: GoogleFonts.bayon(
                      color: Colors.white,
                      fontSize: 48,
                      // color: Colors.green,
                      fontWeight: FontWeight.w500,
                    ),
                  )
                      .elasticIn(
                        duration: const Duration(seconds: 8),
                      )
                      .fadeIn(
                        delay: Duration(
                            seconds: controller.fromRegistration.value ? 4 : 0),
                      )
                ],
              ),
            ),
          ),
          onEnd: controller.navigateToHome,
        ),
      ),
    );
  }
}

Widget afterLogin() {
  return Padding(
    padding: EdgeInsets.all(20),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        ChimeBellText(
          text: 'សួស្តី! Vanneth',
          duration: const Duration(seconds: 2),
          type: AnimationType.word,
          textStyle: GoogleFonts.bayon(
            color: Colors.white,
            fontSize: 48,
            // color: Colors.green,
            fontWeight: FontWeight.w500,
          ),
        ).elasticIn(
          duration: const Duration(seconds: 8),
        ),
      ],
    ),
  );
}

class WelcomeSplashScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<WelcomeScreenController>(() => WelcomeScreenController());
  }
}
