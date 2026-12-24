import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/widgets/app_button.dart';
import 'package:pisa/core/widgets/app_text_field.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class VerifyEmailPage extends GetView<AuthController> {
  const VerifyEmailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: Text('verify_email'.tr)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: scheme.primaryContainer,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.mark_email_read_outlined,
                    size: 40,
                    color: scheme.primary,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'verify_description'.tr,
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),
              Obx(
                () => AppTextField(
                  controller: controller.verifyEmailCtrl,
                  label: 'email_phone_label'.tr,
                  prefixIcon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  textInputAction: TextInputAction.done,
                  errorText: controller.verifyEmailError.value,
                  onSubmitted: (_) => controller.sendResetCode(),
                ),
              ),
              const SizedBox(height: 24),
              Obx(
                () => AppButton(
                  label: 'send_code'.tr,
                  isLoading: controller.isLoading.value,
                  onPressed: controller.sendResetCode,
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: () => Get.back(),
                child: Text('back_to_login'.tr),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
