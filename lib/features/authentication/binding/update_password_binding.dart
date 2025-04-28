import 'package:get/get.dart';
import 'package:pisa/features/authentication/controllers/update_password_controller.dart';

class UpdatePasswordBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => UpdatePasswordController(),
    );
  }
}
