import 'package:bouncing_widget/bouncing_widget.dart';
import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  String text;
  VoidCallback onPressed;
  MainButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return BouncingWidget(
      onPressed: onPressed,
      duration: Duration(milliseconds: 10),
      scaleFactor: .4,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.0),
            color: Color(0xff00702D)),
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
