import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class Tile extends StatelessWidget {
  final String? title;
  final VoidCallback? onTap;
  final IconData? icon;

  const Tile({
    super.key,
    this.title,
    this.onTap,
    this.icon = Icons.info_outline_rounded,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 60,
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: isDarkMode ? Colors.grey.shade800 : Colors.grey.shade300,
              width: 0.5,
            ),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Row(
            children: [
              Icon(
                icon,
                color: AppColor.secondaryColor,
              ),
              const SizedBox(width: 10),
              Text(
                title ?? "tile_information".tr,
                style: TextStyle(
                  color:
                      isDarkMode ? Colors.white : AppColor.textSecondaryColor,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: isDarkMode ? Colors.grey : Colors.grey.shade600,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
