import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pisa/core/constants/pisa_styles.dart';

import '../../translations/pisa_localizations.dart';

class PisaTheme {
  static ThemeData lightTheme = ThemeData(
    primaryColor: AppColor.secondaryColor,
    fontFamily: PISATranslations.locale == Language.english.lang
        ? GoogleFonts.poppins().fontFamily
        : GoogleFonts.kantumruyPro(
      fontWeight: FontWeight.w500
    ).fontFamily,
    scaffoldBackgroundColor: AppColor.primaryColor,
    appBarTheme: AppBarTheme(
      backgroundColor: AppColor.secondaryColor,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.light(
      primary: AppColor.secondaryColor,
      secondary: AppColor.tertiaryColor,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.secondaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData.dark().copyWith(
    primaryColor: AppColor.secondaryColor,
    scaffoldBackgroundColor: Colors.black,
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.black,
      foregroundColor: Colors.white,
      elevation: 0,
    ),
    colorScheme: ColorScheme.dark(
      primary: AppColor.secondaryColor,
      secondary: AppColor.tertiaryColor,
      surface: const Color(0xFF121212),
      background: Colors.black,
    ),
    cardColor: const Color(0xFF121212),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.secondaryColor,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
    dialogBackgroundColor: Colors.black,
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor: Colors.black,
    ),
  );

  static ThemeMode themeMode = ThemeMode.system;
}
