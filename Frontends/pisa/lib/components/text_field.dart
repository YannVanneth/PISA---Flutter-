import 'package:flutter/material.dart';

class TextFieldWidget extends StatelessWidget {
  String labeltext;
  IconData icon;

  TextFieldWidget({super.key, required this.labeltext, required this.icon});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        labelText: labeltext,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        prefixIcon: Icon(icon),
      ),
    );
  }
}
