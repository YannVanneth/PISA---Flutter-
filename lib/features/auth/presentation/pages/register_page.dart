import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/widgets/app_button.dart';
import 'package:pisa/core/widgets/app_text_field.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class RegisterPage extends GetView<AuthController> {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Obx(() {
                  final avatar = controller.pickedAvatar.value;
                  return GestureDetector(
                    onTap: controller.pickAvatar,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 46,
                          backgroundColor: scheme.primaryContainer,
                          backgroundImage: avatar != null
                              ? FileImage(File(avatar.path))
                              : null,
                          child: avatar == null
                              ? Icon(
                                  Icons.person_outline_rounded,
                                  size: 42,
                                  color: scheme.primary,
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: scheme.surface,
                                width: 2,
                              ),
                            ),
                            child: const Icon(
                              Icons.camera_alt_rounded,
                              size: 16,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: Obx(
                      () => AppTextField(
                        controller: controller.regFirstNameCtrl,
                        label: 'First Name',
                        prefixIcon: Icons.badge_outlined,
                        errorText: controller.regFirstNameError.value,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Obx(
                      () => AppTextField(
                        controller: controller.regLastNameCtrl,
                        label: 'Last Name',
                        prefixIcon: Icons.badge_outlined,
                        errorText: controller.regLastNameError.value,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Obx(
                () => AppTextField(
                  controller: controller.regEmailCtrl,
                  label: 'Email',
                  hint: 'you@example.com',
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  errorText: controller.regEmailError.value,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => AppTextField(
                  controller: controller.regPasswordCtrl,
                  label: 'Password',
                  hint: 'At least 8 characters',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  errorText: controller.regPasswordError.value,
                ),
              ),
              const SizedBox(height: 16),
              Obx(
                () => AppTextField(
                  controller: controller.regConfirmPasswordCtrl,
                  label: 'Confirm Password',
                  prefixIcon: Icons.lock_outline_rounded,
                  isPassword: true,
                  textInputAction: TextInputAction.done,
                  errorText: controller.regConfirmPasswordError.value,
                ),
              ),
              const SizedBox(height: 28),
              Obx(
                () => AppButton(
                  label: 'Sign Up',
                  isLoading: controller.isLoading.value,
                  onPressed: controller.register,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Already have an account? ',
                    style: textTheme.bodyMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Text(
                      'Sign In',
                      style: textTheme.bodyMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
