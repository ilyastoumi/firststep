import 'package:flutter/material.dart';

class AppTheme {
  static const primary = Color(0xFF1F3A5F);
  static const accent = Color(0xFFC9A227);

  static ThemeData _base(Brightness b) => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: primary, brightness: b),
    scaffoldBackgroundColor: b == Brightness.light
        ? const Color(0xFFF5F7FA)
        : null,
    appBarTheme: const AppBarTheme(
      backgroundColor: primary,
      foregroundColor: Colors.white,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(8)),
      ),
    ),
  );

  static final light = _base(Brightness.light);
  static final dark = _base(Brightness.dark);
}
