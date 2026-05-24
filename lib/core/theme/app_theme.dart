import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class AppTheme {
  static ThemeData get light {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: kBg,
      colorScheme: const ColorScheme.light(
        primary: kGreen,
        secondary: kGreenDark,
        surface: kCard,
        onSurface: kInk,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: kBg,
        foregroundColor: kInk,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardThemeData(
        color: kCard,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: kBorder),
        ),
      ),
      dividerColor: kBorder,
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontWeight: FontWeight.w800,
          color: kInk,
        ),
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          color: kInk,
        ),
        titleLarge: TextStyle(
          fontWeight: FontWeight.w700,
          color: kInk,
        ),
        titleMedium: TextStyle(
          fontWeight: FontWeight.w600,
          color: kInk,
        ),
        bodyLarge: TextStyle(
          fontWeight: FontWeight.w600,
          color: kInk,
        ),
        bodyMedium: TextStyle(
          fontWeight: FontWeight.w600,
          color: kInkMid,
        ),
        labelLarge: TextStyle(
          fontWeight: FontWeight.w700,
          color: kInk,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: kCard,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: kBorder),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: kGreen,
        foregroundColor: Colors.white,
      ),
    );
  }
}
