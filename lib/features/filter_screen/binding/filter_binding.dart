import 'package:get/get.dart';
import 'package:pisa/features/filter_screen/controller/filter_controller.dart';

class FilterBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => FilterController());
  }
}