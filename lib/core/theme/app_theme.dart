import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF0D1B4C),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFFFFC400),
      brightness: Brightness.dark,
    ),
  );
}