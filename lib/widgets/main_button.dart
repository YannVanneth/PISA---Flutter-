import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class MainButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final Color? backgroundColor;
  final Color? textColor;
  final bool isOutlined;
  final double? width;
  final double height;

  const MainButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.isOutlined = false,
    this.width,
    this.height = 50,
  });

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    final bgColor = backgroundColor ?? AppColor.secondaryColor;
    final txtColor = textColor ?? Colors.white;

    return BouncingWidget(
      onPressed: onPressed,
      duration: const Duration(milliseconds: 150),
      scaleFactor: .4,
      child: Container(
        height: height,
        width: width ?? double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12.0),
          color: isOutlined ? Colors.transparent : bgColor,
          border: isOutlined
              ? Border.all(
                  color: isDarkMode ? Colors.white : bgColor,
                  width: 1.5,
                )
              : null,
          boxShadow: isOutlined || isDarkMode
              ? null
              : [
                  BoxShadow(
                    color: bgColor.withOpacity(0.3),
                  ),
                ],
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color:
                  isOutlined ? (isDarkMode ? Colors.white : bgColor) : txtColor,
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
        ),
      ),
    );
  }
}
