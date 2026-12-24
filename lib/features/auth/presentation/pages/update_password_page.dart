import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/widgets/app_button.dart';
import 'package:pisa/core/widgets/app_text_field.dart';
import 'package:pisa/features/auth/domain/entities/user_entity.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class UpdatePasswordPage extends GetView<AuthController> {
  const UpdatePasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (Get.arguments as Map?) ?? const {};
    final user = args['user'] is UserEntity
        ? args['user'] as UserEntity
        : controller.currentUser.value ?? const UserEntity();

    return Scaffold(
      appBar: AppBar(title: Text('change_password'.tr)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Obx(
                () => AppTextField(
                  controller: controller.updatePasswordCtrl,
                  label: 'New Password',
                  hint: 'At least 6 characters',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  errorText: controller.updatePasswordError.value,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => AppTextField(
                  controller: controller.updateConfirmPasswordCtrl,
                  label: 'Confirm Password',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  errorText: controller.updateConfirmPasswordError.value,
                ),
              ),
              const SizedBox(height: 28),
              Obx(
                () => AppButton(
                  label: 'Update Password',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.updatePassword(user),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
