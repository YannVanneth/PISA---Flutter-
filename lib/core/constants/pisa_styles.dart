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
  static const Color backgrounddark = Color(0xFF181C14);
  static const Color backButton = Color(0xFF18230F);
  static const Color textDark = Color(0xFFEEEEEE);

  // Dark theme colors
  static const Color darkPrimaryColor = Color(0xFF121212);
  static const Color darkSecondaryColor =
      Color(0xFF2E9959); // Lighter green for better visibility
  static const Color darkTertiaryColor = Color(0xFF3FAB6E);
  static const Color darkTextPrimaryColor = Color(0xFFFFFFFF);
  static const Color darkTextSecondaryColor = Color(0xFFE0E0E0);
  static const Color darkTexttieraryColor =
      Color(0x99FFFFFF); // Semi-transparent white

  // Helper method to get color based on brightness
  static Color getColor(
      Color lightColor, Color darkColor, Brightness brightness) {
    return brightness == Brightness.light ? lightColor : darkColor;
  }
}

class AppFonts extends PisaStyles {
  static final kantumruyPro = GoogleFonts.kantumruyPro();
  static final poppins = GoogleFonts.poppins();
}
