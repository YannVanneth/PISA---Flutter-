import 'package:get/get.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';

import '../../authentication/controllers/setting_screen_controller.dart';
import '../../home_screen/controller/home_controller.dart';
import '../controller/nav_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<HomeController>(() {
      final navController = Get.find<NavController>();
      return HomeController(account: navController.account.value);
    });
    Get.lazyPut(
      () => SettingScreenController(),
    );

    Get.lazyPut(
      () => NavController(),
    );

    Get.put(NotificationController(), permanent: true);
    // Add more controllers here
  }
}
