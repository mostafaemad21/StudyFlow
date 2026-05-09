import 'package:flutter/material.dart';

class AppColors {
  static const navy = Color(0xFF0B1026);
  static const deepBlue = Color(0xFF172554);
  static const indigo = Color(0xFF312E81);
  static const primary = Color(0xFF7C3AED);
  static const purpleSoft = Color(0xFFEDE9FE);
  static const background = Color(0xFFF8FAFC);
  static const card = Colors.white;
  static const text = Color(0xFF0F172A);
  static const muted = Color(0xFF64748B);
  static const border = Color(0xFFE2E8F0);
  static const green = Color(0xFF16A34A);
  static const orange = Color(0xFFF97316);
  static const amber = Color(0xFFF59E0B);
  static const red = Color(0xFFEF4444);
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    ),
    fontFamily: 'Roboto',
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.background,
      elevation: 0,
      centerTitle: false,
    ),
  );
}
