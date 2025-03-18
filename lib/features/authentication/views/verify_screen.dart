import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/widgets/main_button.dart';
import 'package:pisa/widgets/pisa_text_field.dart';
import './otp_screen.dart';

class VerifyScreen extends StatelessWidget {
  const VerifyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        // title: SvgPicture.asset(
        //   'assets/images/svg/PISA - Logo.svg',
        //   height: 50,
        //   colorFilter: isDarkMode
        //       ? const ColorFilter.mode(Colors.white, BlendMode.srcIn)
        //       : null,

        leading: GestureDetector(
          onTap: () => Get.back(),
          child: Icon(Icons.arrow_back_ios),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDarkMode
                        ? AppColor.secondaryColor.withOpacity(0.15)
                        : AppColor.secondaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(16),
                    border: isDarkMode
                        ? Border.all(
                            color: AppColor.secondaryColor.withOpacity(0.3),
                            width: 0.5)
                        : null,
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: AppColor.secondaryColor
                              .withOpacity(isDarkMode ? 0.2 : 0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          Icons.mail_outline_rounded,
                          color: AppColor.secondaryColor,
                          size: 28,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "verify_email".tr,
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: isDarkMode
                                    ? Colors.white
                                    : AppColor.textSecondaryColor,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              "verify_description".tr,
                              style: TextStyle(
                                fontSize: 14,
                                color: (isDarkMode
                                        ? Colors.white
                                        : AppColor.textSecondaryColor)
                                    .withOpacity(0.7),
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                PisaTextField(
                  labelText: "email_phone_label".tr,
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 24),
                MainButton(
                  text: "send_code".tr,
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const OtpScreen(),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 24),
                Center(
                  child: TextButton.icon(
                    onPressed: () => Navigator.pop(context),
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      size: 18,
                      color: AppColor.secondaryColor,
                    ),
                    label: Text(
                      "back_to_login".tr,
                      style: TextStyle(
                        color: AppColor.secondaryColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
