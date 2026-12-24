import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/widgets/app_button.dart';
import 'package:pisa/core/widgets/app_text_field.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class UpdateProfilePage extends GetView<AuthController> {
  const UpdateProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: Text('change_info'.tr)),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Obx(() {
                  final picked = controller.pickedAvatar.value;
                  final remoteUrl = controller.currentUser.value?.imageUrl;
                  ImageProvider? image;
                  if (picked != null) {
                    image = FileImage(File(picked.path));
                  } else if (remoteUrl != null && remoteUrl.isNotEmpty) {
                    image = NetworkImage(remoteUrl);
                  }

                  return GestureDetector(
                    onTap: controller.pickAvatar,
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 50,
                          backgroundColor: scheme.primaryContainer,
                          backgroundImage: image,
                          child: image == null
                              ? Icon(
                                  Icons.person_outline_rounded,
                                  size: 46,
                                  color: scheme.primary,
                                )
                              : null,
                        ),
                        Positioned(
                          bottom: 0,
                          right: 0,
                          child: Container(
                            padding: const EdgeInsets.all(7),
                            decoration: BoxDecoration(
                              color: scheme.primary,
                              shape: BoxShape.circle,
                              border:
                                  Border.all(color: scheme.surface, width: 2),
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
              const SizedBox(height: 28),
              AppTextField(
                controller: controller.editFirstNameCtrl,
                label: 'First Name',
                prefixIcon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: controller.editLastNameCtrl,
                label: 'Last Name',
                prefixIcon: Icons.person_outline_rounded,
              ),
              const SizedBox(height: 16),
              AppTextField(
                controller: controller.editPasswordCtrl,
                label: 'New Password (optional)',
                prefixIcon: Icons.lock_outline_rounded,
                isPassword: true,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: 28),
              Obx(
                () => AppButton(
                  label: 'Save Changes',
                  isLoading: controller.isLoading.value,
                  onPressed: controller.updateProfile,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
