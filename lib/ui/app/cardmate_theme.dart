import 'package:flutter/material.dart';

import '../styles/cardmate_style.dart';

ThemeData buildCardmateTheme(CardmateStyle style) {
  return ThemeData(
    useMaterial3: true,
    brightness: style.brightness,
    scaffoldBackgroundColor: style.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: style.primary,
      brightness: style.brightness,
      primary: style.primary,
      secondary: style.accent,
      surface: style.surface,
      onSurface: style.text,
    ),
    textTheme: TextTheme(
      headlineLarge: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(fontSize: 14, height: 1.35),
    ).apply(bodyColor: style.text, displayColor: style.text),
  );
}
