import 'package:get/get.dart';
import 'package:pisa/features/chatbot/controller/chatbot_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => ChatbotController(),
    );
    // Add more controllers here
  }
}
