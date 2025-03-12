import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

// ignore: must_be_immutable
class MainButton extends StatelessWidget {
  String text;
  VoidCallback onPressed;
  MainButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return BouncingWidget(
      onPressed: onPressed,
      duration: Duration(milliseconds: 150),
      scaleFactor: .4,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            color: AppColor.secondaryColor),
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: Colors.white),
          ),
        ),
      ),
    );
  }
}
