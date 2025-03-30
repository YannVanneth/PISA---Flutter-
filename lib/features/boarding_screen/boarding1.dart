import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/routes/app_routes.dart';

class BoardingOne extends StatefulWidget {
  const BoardingOne({super.key});

  @override
  State<BoardingOne> createState() => _BoardingOneState();
}

class _BoardingOneState extends State<BoardingOne> {
  final introKey = GlobalKey<IntroductionScreenState>();

  Widget _buildImage(String assetName) {
    return Image.asset('assets/images/boarding/$assetName', fit: BoxFit.cover);
  }

  void _onIntroEnd() {
    Get.toNamed(RoutesName.login);
  }

  @override
  Widget build(BuildContext context) {
    final pageDecoration = PageDecoration(
      titleTextStyle:
          TextStyle(fontSize: 32.0, color: AppColor.textSecondaryColor),
      bodyTextStyle: TextStyle(
        fontSize: 16.0,
        color: AppColor.texttieraryColor.withOpacity(0.8),
      ),
      bodyPadding: EdgeInsets.symmetric(vertical: 5),
      pageColor: AppColor.primaryColor,
      imagePadding: EdgeInsets.only(
        top: 18.0,
      ),
      imageFlex: 1,
      bodyFlex: 1,
    );

    return Scaffold(
      body: IntroductionScreen(
        key: introKey,
        globalBackgroundColor: Colors.white,
        allowImplicitScrolling: true,
        autoScrollDuration: 5000,
        infiniteAutoScroll: true,
          controlsPadding: EdgeInsets.only(bottom: Get.height * 0.01 , top: Get.height * 0.01) ,
        globalFooter: Padding(
          padding: EdgeInsets.only(bottom: Get.height * 0.16),
          child: Container(
            width: Get.width,
            height: Get.height * 0.06,
            margin: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                maximumSize: Size(Get.width,Get.height * 0.06),
                backgroundColor: AppColor.secondaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
              child: const Text(
                "Get Started",
                style: TextStyle(
                  fontSize: 16.0,
                  fontWeight: FontWeight.bold,
                  color: AppColor.primaryColor,
                ),
              ),
              onPressed: () => _onIntroEnd(),
            ),
          ),
        ),
        pages: [
          PageViewModel(
            title: "Discover the Best Recipes for You",
            bodyWidget: Column(
              children: [
                const Text(
                  "Explore story-healthy and delicious recipes to boost your lifestyle.",
                  style: TextStyle(fontSize: 16.0, color: Colors.grey),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16.0),
                // Add spacing between text and button
              ],
            ),
            image: _buildImage('discover.png'),
            decoration: pageDecoration,
          ),
          PageViewModel(
            title: "Connect with Other Chefs",
            body:
                "Join a vibrant community of food lovers and share your cooking journey.",
            image: _buildImage('connectWithOtherCheft.png'),
            decoration: pageDecoration,
          ),
          PageViewModel(
            title: "Find Recipes Easily with Smart Filters",
            body:
                "Quickly search recipes by ingredients, cooking time, or dietary needs.",
            image: _buildImage('connectWithOtherCheft.png'),
            decoration: pageDecoration,
          ),
        ],
        showSkipButton: true,
        skip: const Text(
          "Skip",
          style: TextStyle(
              color: AppColor.secondaryColor, fontWeight: FontWeight.bold),
        ),
        next: const Icon(Icons.arrow_forward, color: AppColor.secondaryColor),
        done: const Text(
          "Done",
          style: TextStyle(
              fontWeight: FontWeight.bold, color: AppColor.secondaryColor),
        ),
        onDone: () => _onIntroEnd(),
        dotsFlex: 1,
        dotsDecorator: DotsDecorator(
          size: const Size.square(10.0),
          activeSize: const Size(20.0, 10.0),
          activeColor: AppColor.secondaryColor,
          color: AppColor.texttieraryColor,
          spacing: const EdgeInsets.symmetric(horizontal: 3.0),
          activeShape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25.0),
          ),
        ),
      ),
    );
  }
}
