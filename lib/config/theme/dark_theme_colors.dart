import 'package:flutter/material.dart';

class DarkThemeColors {
  static const textColor = Color(0xFFeae9fc);
  static const backgroundColor = Color(0xFF121212);
  static const secondaryColor = Color.fromARGB(255, 114, 209, 233);
  static const secondaryFgColor = Color(0xFF121212);
  static const primaryColor = Color.fromARGB(255, 92, 39, 190);
  static const primaryFgColor = Color(0xFFeae9fc);
  static const accentColor = Color(0xFFe9e2e2);
  static const accentFgColor = Color(0xFF121212);

  static const colorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color.fromARGB(255, 54, 39, 190),
    onPrimary: primaryFgColor,
    secondary: Color.fromARGB(255, 146, 114, 233),
    onSecondary: secondaryFgColor,
    tertiary: accentColor,
    onTertiary: accentFgColor,
    surface: backgroundColor,
    onSurface: textColor,
    error: Color.fromARGB(255, 40, 30, 179),
    onError: Color.fromARGB(255, 64, 16, 96),
  );
}
