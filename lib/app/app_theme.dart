import 'package:flutter/material.dart';

class AppTheme {
  static const Color background = Color(0xFF090B10);
  static const Color surface = Color(0xFF151922);
  static const Color accent = Color(0xFFE50935);
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: accent,
      surface: surface,
    ),
    appBarTheme: const AppBarTheme(
      backgroundColor: background,
      elevation: 0,
    ),
    useMaterial3: true,
  );
}