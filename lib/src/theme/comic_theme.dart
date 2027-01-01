import 'package:flutter/material.dart';

class ComicColors {
  static const black = Color(0xFF111111);
  static const cream = Color(0xFFFFF8DF);
  static const paper = Color(0xFFFFFDF4);
  static const red = Color(0xFFE7332F);
  static const blue = Color(0xFF0069B8);
  static const yellow = Color(0xFFFFD51F);
  static const green = Color(0xFF27AE60);
  static const purple = Color(0xFF7B3FB6);
}

class ComicTheme {
  static ThemeData light() {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: ComicColors.cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ComicColors.red,
        brightness: Brightness.light,
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          fontSize: 42,
          fontWeight: FontWeight.w900,
          height: .92,
          letterSpacing: -1.5,
          color: ComicColors.black,
        ),
        headlineMedium: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w900,
          height: 1,
          color: ComicColors.black,
        ),
        titleLarge: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w900,
          color: ComicColors.black,
        ),
        bodyMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w700,
          color: ComicColors.black,
        ),
      ),
    );
  }
}
