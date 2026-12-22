import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const _seedColor = Colors.teal;

  static final ThemeData light = _themeFor(Brightness.light);
  static final ThemeData dark = _themeFor(Brightness.dark);

  static ThemeData _themeFor(Brightness brightness) => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: _seedColor,
      brightness: brightness,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
    ),
  );
}
