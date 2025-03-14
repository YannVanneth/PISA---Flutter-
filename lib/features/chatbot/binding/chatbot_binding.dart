import 'package:get/get.dart';

import '../controller/chatbot_controller.dart';

class ChatbotBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => ChatbotController());
  }
}
