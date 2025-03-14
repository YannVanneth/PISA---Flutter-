import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';

class PisaTheme {
  static ThemeData lightTheme = FlexThemeData.light(
    scheme: FlexScheme.mandyRed,
    primaryTextTheme: TextTheme(
      labelMedium: TextStyle(
        color: Colors.white,
      ),
    ),
  );

  static ThemeData darkTheme = FlexThemeData.dark(
    scheme: FlexScheme.mandyRed,
    primaryTextTheme: TextTheme(
      labelMedium: TextStyle(
        color: Colors.black,
      ),
    ),
  );

  static ThemeMode themeMode = ThemeMode.light;
}
