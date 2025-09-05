import 'package:flutter/material.dart';

class AppColors {
  static const navy = Color(0xFF0B1E3A);
  static const navyVariant = Color(0xFF133056);
  static const accent = Color(0xFF4C8BF5);
}

ThemeData lightTheme() => ThemeData(
  brightness: Brightness.light,
  colorScheme: const ColorScheme.light(
    primary: AppColors.navy,
    secondary: AppColors.accent,
    background: Colors.white,
  ),
  scaffoldBackgroundColor: Colors.white,
  appBarTheme: const AppBarTheme(
    backgroundColor: Colors.white,
    foregroundColor: AppColors.navy,
    elevation: 0,
  ),
  useMaterial3: true,
);

ThemeData darkTheme() => ThemeData(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    primary: AppColors.navy,
    secondary: AppColors.accent,
    background: Color(0xFF0A0A0A),
  ),
  scaffoldBackgroundColor: const Color(0xFF0A0A0A),
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF0A0A0A),
    foregroundColor: Colors.white,
    elevation: 0,
  ),
  useMaterial3: true,
);
