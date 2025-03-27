import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

// ignore: must_be_immutable
class TextFieldWidget extends StatelessWidget {
  String labelText;
  IconData icon;
  TextEditingController controller;

  TextFieldWidget(
      {super.key,
      required this.labelText,
      required this.icon,
      required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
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
