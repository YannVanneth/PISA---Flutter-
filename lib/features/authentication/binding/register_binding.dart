import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/register_Screen_controller.dart';

class RegisterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RegisterScreenController());
  }
}