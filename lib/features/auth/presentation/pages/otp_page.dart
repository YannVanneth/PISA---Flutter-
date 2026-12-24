import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:pisa/core/widgets/app_button.dart';
import 'package:pisa/features/auth/presentation/controllers/auth_controller.dart';

class OtpPage extends GetView<AuthController> {
  const OtpPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = (Get.arguments as Map?) ?? const {};
    final email = args['email']?.toString() ?? '';
    final isFromVerify = args['isFromVerify'] == true;
    final token = args['token']?.toString();

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    final pinTheme = PinTheme(
      width: 56,
      height: 60,
      textStyle: textTheme.titleLarge?.copyWith(
        fontWeight: FontWeight.w700,
        color: scheme.onSurface,
      ),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: scheme.outline),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Verification Code')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Text(
                'Enter the 4-digit code sent to',
                textAlign: TextAlign.center,
                style: textTheme.bodyMedium?.copyWith(
                  color: scheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                email,
                textAlign: TextAlign.center,
                style: textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: scheme.primary,
                ),
              ),
              const SizedBox(height: 32),
              Center(
                child: Pinput(
                  controller: controller.otpCtrl,
                  length: 4,
                  defaultPinTheme: pinTheme,
                  focusedPinTheme: pinTheme.copyWith(
                    decoration: pinTheme.decoration?.copyWith(
                      border: Border.all(color: scheme.primary, width: 2),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Obx(
                () => AppButton(
                  label: 'Verify',
                  isLoading: controller.isLoading.value,
                  onPressed: () => controller.verifyOtp(
                    email: email,
                    isFromVerify: isFromVerify,
                    token: token,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => controller.resendOtp(
                  email: email,
                  isFromVerify: isFromVerify,
                ),
                child: const Text('Resend Code'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
