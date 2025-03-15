import 'package:get/get.dart';
import '../../chatbot/controller/chatbot_controller.dart';
import '../../settings/controller/setting_screen_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ChatbotController(),
    );

    Get.lazyPut(
      () => SettingScreenController(),
    );
    // Add more controllers here
  }
}
