import 'package:get/get.dart';
import 'package:pisa/core/services/pusher_service.dart';
import 'package:pisa/features/auth/domain/entities/user_entity.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class NavigationController extends GetxController {
  final RxInt currentIndex = 0.obs;

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    if (args is UserEntity) {
      Get.find<AuthController>().setCurrentUser(args);
    }
    _initRealtime();
  }

  Future<void> _initRealtime() async {
    await PusherService.instance.initialize();
    await PusherService.instance.subscribe('pisa-users');
    final profileId =
        Get.find<AuthController>().currentUser.value?.userProfileId;
    if (profileId != null) {
      await PusherService.instance.subscribe('pisa-users.$profileId');
    }
  }

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
