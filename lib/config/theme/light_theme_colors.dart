import 'package:flutter/material.dart';

class LightThemeColors {
  static const textColor = Color(0xFF040316);
  static const backgroundColor = Color(0xFFEEEEEE);
  static const primaryColor = Color.fromARGB(255, 34, 22, 142);
  static const primaryFgColor = Color(0xFFEEEEEE);
  static const secondaryColor = Color.fromARGB(130, 64, 148, 216);
  static const secondaryFgColor = Color(0xFF040316);
  static const accentColor = Color(0xFF1D1616);
  static const accentFgColor = Color(0xFFEEEEEE);

  static const colorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color.fromARGB(255, 48, 22, 142),
    onPrimary: primaryFgColor,
    secondary: Color.fromARGB(130, 64, 155, 216),
    onSecondary: secondaryFgColor,
    tertiary: accentColor,
    onTertiary: accentFgColor,
    surface: backgroundColor,
    onSurface: textColor,
    error: Color.fromARGB(255, 30, 40, 179),
    onError: Color.fromARGB(255, 16, 51, 96),
  );
}
