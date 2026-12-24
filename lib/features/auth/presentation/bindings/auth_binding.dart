import 'package:get/get.dart';
import 'package:pisa/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:pisa/features/auth/domain/repositories/auth_repository.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    if (!Get.isRegistered<AuthRepository>()) {
      Get.put<AuthRepository>(AuthRepositoryImpl(), permanent: true);
    }
    if (!Get.isRegistered<AuthController>()) {
      Get.put<AuthController>(
        AuthController(repository: Get.find<AuthRepository>()),
        permanent: true,
      );
    }
  }
}
