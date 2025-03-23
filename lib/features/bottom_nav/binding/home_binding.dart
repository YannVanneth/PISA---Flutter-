import 'package:get/get.dart';

import '../../authentication/controllers/setting_screen_controller.dart';
import '../../home_screen/controller/home_controller.dart';
import '../controller/nav_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(
      () => HomeController(),
    );

    Get.lazyPut(
      () => SettingScreenController(),
    );

    Get.lazyPut(
      () => NavController(),
    );
    // Add more controllers here
  }
}
