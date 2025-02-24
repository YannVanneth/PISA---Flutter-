import 'package:flutter/material.dart';

abstract class PisaStyles {}

/*

   HOW TO USE :

   import 'package:pisa/core/constants/pisa_styles.dart' as pisa_styles;

   example with colors :
      Container(color: pisa_styles.AppColor.primary),

*/

class AppColor extends PisaStyles {
  static const Color primary = Color(0xffffffff);
  static const Color secondary = Color(0xff00702d);
  static const Color tertiary = Color(0xff2e9959);
}
