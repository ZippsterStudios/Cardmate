import 'package:flutter/material.dart';

ThemeData buildCardmateTheme() {
  const background = Color(0xFF171916);
  const surface = Color(0xFF23251F);
  const gold = Color(0xFFD6B05F);
  const ink = Color(0xFFF5EBD5);

  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: background,
    colorScheme: const ColorScheme.dark(
      primary: gold,
      secondary: Color(0xFF72A98F),
      surface: surface,
      onPrimary: Color(0xFF201B10),
      onSurface: ink,
    ),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(fontSize: 42, fontWeight: FontWeight.w800),
      titleLarge: TextStyle(fontSize: 22, fontWeight: FontWeight.w700),
      titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
      bodyMedium: TextStyle(fontSize: 14, height: 1.35),
    ),
  );
}
