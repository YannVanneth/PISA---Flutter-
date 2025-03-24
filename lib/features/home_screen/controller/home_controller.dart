import 'package:get/get.dart';
import 'package:pisa/features/notification/controller/notification_controller.dart';

class HomeController extends GetxController {
  var imgurl =
      "https://i.pinimg.com/736x/88/aa/9c/88aa9c78a8c4704bea98e776fdb32863.jpg"
          .obs;
  var title = "ឆាឡុកឡាក់".obs;
  final greeting = "អរុណសួស្តី".obs;
  final unReadNotification = 0.obs;

  @override
  void onInit() {
    super.onInit();
    greetingTime();
  }

  Future<void> updateUnReadNotification() async {
    unReadNotification(
        Get.find<NotificationController>().countUnreadNotifications());
  }

  void greetingTime() {
    var time = DateTime.now().hour;
    if (time >= 6 && time < 12) {
      greeting('HomeScreen_Good_Morning'.tr);
    } else if (time >= 12 && time < 18) {
      greeting('HomeScreen_Good_Afternoon'.tr);
    } else if (time >= 18 && time < 21) {
      greeting('HomeScreen_Good_Evening'.tr);
    } else {
      greeting('HomeScreen_Good_Night'.tr);
    }
  }
}
