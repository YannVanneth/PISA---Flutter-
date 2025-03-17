import 'package:get/get.dart';
import 'package:pisa/features/home_screen/controller/home_controller.dart';

import '../../chatbot/controller/chatbot_controller.dart';
import '../../settings/controller/setting_screen_controller.dart';
import '../controller/nav_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ChatbotController(),
    );

    Get.lazyPut(
      () => SettingScreenController(),
    );

    Get.lazyPut(
      () => HomeController(),
    );

    Get.lazyPut(
      () => NavController(),
    );
    // Add more controllers here
  }
}
