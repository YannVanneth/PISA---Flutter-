import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pisa/core/constants/pisa_styles.dart';
import 'package:pisa/translations/pisa_localizations.dart';

class PisaTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: AppColor.secondaryColor,
      secondary: AppColor.tertiaryColor,
      tertiary: AppColor.tertiaryColor,
      background: AppColor.primaryColor,
      error: AppColor.errorColor,
      onPrimary: AppColor.textPrimaryColor,
      onSecondary: AppColor.textPrimaryColor,
      onBackground: AppColor.textSecondaryColor,
      onError: AppColor.textPrimaryColor,
    ),
    scaffoldBackgroundColor: AppColor.primaryColor,
    fontFamily: PISATranslations.locale == Language.khmer.lang
        ? GoogleFonts.kantumruyPro().fontFamily
        : GoogleFonts.poppins().fontFamily,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColor.textSecondaryColor),
      bodyMedium: TextStyle(color: AppColor.textSecondaryColor),
      titleLarge: TextStyle(color: AppColor.textSecondaryColor),
      titleMedium: TextStyle(color: AppColor.textSecondaryColor),
      titleSmall: TextStyle(color: AppColor.textSecondaryColor),
      labelMedium: TextStyle(color: AppColor.textPrimaryColor),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: AppColor.tertiaryColor,
      secondary: AppColor.secondaryColor,
      tertiary: AppColor.tertiaryColor,
      background: Color(0xFF121212),
      error: AppColor.errorColor,
      onPrimary: AppColor.textPrimaryColor,
      onSecondary: AppColor.textPrimaryColor,
      onBackground: AppColor.primaryColor,
      onError: AppColor.textPrimaryColor,
    ),
    scaffoldBackgroundColor: Color(0xFF121212),
    fontFamily: PISATranslations.locale == Language.khmer.lang
        ? GoogleFonts.kantumruyPro().fontFamily
        : GoogleFonts.poppins().fontFamily,
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: AppColor.primaryColor),
      bodyMedium: TextStyle(color: AppColor.primaryColor),
      titleLarge: TextStyle(color: AppColor.primaryColor),
      titleMedium: TextStyle(color: AppColor.primaryColor),
      titleSmall: TextStyle(color: AppColor.primaryColor),
      labelMedium: TextStyle(color: AppColor.textSecondaryColor),
    ),
  );

  static ThemeMode themeMode = ThemeMode.system;
}
