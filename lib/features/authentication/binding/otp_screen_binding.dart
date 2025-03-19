import 'package:get/get.dart';

import '../controllers/opt_screen_controller.dart';

class OtpScreenBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => OptScreenController(),
    );
  }
}
