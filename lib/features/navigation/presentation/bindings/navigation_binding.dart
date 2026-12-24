import 'package:get/get.dart';
import 'package:pisa/features/navigation/presentation/controllers/navigation_controller.dart';
import 'package:pisa/features/recipes/presentation/bindings/recipe_bindings.dart';

class NavigationBinding extends Bindings {
  @override
  void dependencies() {
    HomeBinding().dependencies();
    Get.lazyPut(() => NavigationController());
  }
}
