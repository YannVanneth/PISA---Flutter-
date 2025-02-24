import 'package:flutter/material.dart';

abstract class PisaStyles {}

/*

   HOW TO USE :

   import 'package:pisa/core/constants/pisa_styles.dart' as pisa_styles;

   example with colors :
      Container(color: pisa_styles.AppColor.primary),

*/

class AppColor extends PisaStyles {
  AppColor._();
  static Color primaryColor = const Color(0xFFFAFAFA);
  static Color secondaryColor = const Color(0xFF00702D);
  static Color tertiaryColor = const Color(0xFF2E9959);
  static Color textPrimaryColor = const Color(0xFFFFFFFF);
  static Color textSecondaryColor = const Color(0xFF111827);
  static Color texttieraryColor = const Color(0x34343434);
  static Color errorColor = const Color(0xFFFF3333);
}
