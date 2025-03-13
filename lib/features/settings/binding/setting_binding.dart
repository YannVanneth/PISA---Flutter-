import 'package:get/get.dart';

import '../controller/setting_screen_controller.dart';

class SettingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SettingScreenController());
  }
}
