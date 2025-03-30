import 'package:get/get.dart';
import 'package:pisa/features/details/controller/detail_controller.dart';

class DetailBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
          () => DetailController(),
    );
  }
}