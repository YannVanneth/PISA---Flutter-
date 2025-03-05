import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:flutter_svg/svg.dart';

// ignore: must_be_immutable
class Button extends StatelessWidget {
  String icon;
  String text;
  Function()? onTap;
  Button(
      {super.key, required this.icon, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Bounceable(
      scaleFactor: .4,
      duration: Duration(milliseconds: 150),
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border.all(
            color: Color(0xff2E9959),
            width: 1,
          ),
          borderRadius: BorderRadius.circular(12.0),
        ),
        child: Center(
          child: Row(
            spacing: 20,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SvgPicture.asset(
                'assets/images/svg/$icon',
                height: 24,
                width: 24,
              ),
              Text(
                text,
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
