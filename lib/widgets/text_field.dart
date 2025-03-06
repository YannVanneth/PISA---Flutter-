import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

class TextFieldWidget extends StatelessWidget {
  String labelText;
  IconData icon;

  TextFieldWidget({super.key, required this.labelText, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        focusColor: AppColor.tertiaryColor,
        hintText: labelText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide(color: AppColor.tertiaryColor),
        ),
        prefixIcon: Icon(icon),
      ),
    );
  }
}
