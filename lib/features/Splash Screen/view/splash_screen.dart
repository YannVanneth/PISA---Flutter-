import 'package:animate_do/animate_do.dart';
import 'package:another_flutter_splash_screen/another_flutter_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pisa/features/Splash%20Screen/controller/splash_screen_controller.dart';

import '../../../core/constants/pisa_styles.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SplashScreenController>();
    return Scaffold(
      body: FlutterSplashScreen(
        duration: Duration(seconds: 3),
        onEnd: () => controller.navigateToNextScreen(),
        backgroundColor: AppColor.primaryColor,
        splashScreenBody: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                flex: 2,
                child: SizedBox(
                  width: Get.width * 0.75,
                  child: SvgPicture.asset(
                    'assets/images/svg/PISA_logo.svg',
                    width: 345,
                  ).elasticInDown(),
                ),
              ),
              SizedBox(
                width: Get.width * 0.90,
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Sponsored by",
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 16,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            spacing: 2,
                            children: [
                              Image.asset('assets/images/png/CBRD - Logo.png')
                                  .fadeIn(
                                delay: Duration(seconds: 1),
                              ),
                              Image.asset('assets/images/png/MPTC - Logo.png')
                                  .fadeIn(
                                delay: Duration(milliseconds: 1300),
                              ),
                            ],
                          ),
                          Image.asset('assets/images/png/ANT_logo.png')
                              .elasticIn(),
                        ],
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
