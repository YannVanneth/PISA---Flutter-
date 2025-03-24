import 'package:get/get.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';

class NotificationBinding extends Bindings {
  @override
  void dependencies() {
    Get.find<NotificationController>();
  }
}
