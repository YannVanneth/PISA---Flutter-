import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class PisaStyles {}

/*

   HOW TO USE :

   import 'package:pisa/core/constants/pisa_styles.dart' as pisa_styles;

   example with colors :
      Container(color: pisa_styles.AppColor.primary),

      example with fonts :
      Text(text, style: pisa_styles.AppFonts.poppins),

*/

class AppColor extends PisaStyles {
  AppColor._();
  static const Color primaryColor = Color(0xFFFAFAFA);
  static const Color secondaryColor = Color(0xFF00702D);
  static const Color tertiaryColor = Color(0xFF2E9959);
  static const Color textPrimaryColor = Color(0xFFFFFFFF);
  static const Color textSecondaryColor = Color(0xFF111827);
  static const Color texttieraryColor = Color(0x34343434);
  static const Color errorColor = Color(0xFFFF3333);
}

class AppFonts extends PisaStyles {
  static final kantumruyPro = GoogleFonts.kantumruyPro();
  static final poppins = GoogleFonts.poppins();
}
