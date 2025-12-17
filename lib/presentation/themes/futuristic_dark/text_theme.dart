import 'package:flutter/material.dart';

TextTheme futuristicDarkTextTheme() {
  return const TextTheme(
    // Headings
    displayLarge: TextStyle(
      fontFamily: 'Orbitron',
      fontSize: 48,
      fontWeight: FontWeight.w600,
      letterSpacing: 1.2,
    ),
    displayMedium: TextStyle(
      fontFamily: 'Orbitron',
      fontSize: 36,
      fontWeight: FontWeight.w600,
    ),
    headlineLarge: TextStyle(
      fontFamily: 'Orbitron',
      fontSize: 24,
      fontWeight: FontWeight.w500,
    ),

    // Body
    bodyLarge: TextStyle(
      fontFamily: 'Inter',
      fontSize: 16,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Inter',
      fontSize: 14,
      fontWeight: FontWeight.w400,
    ),

    // UI labels
    labelLarge: TextStyle(
      fontFamily: 'Inter',
      fontSize: 14,
      fontWeight: FontWeight.w500,
    ),
    labelMedium: TextStyle(
      fontFamily: 'Inter',
      fontSize: 12,
      fontWeight: FontWeight.w500,
    ),
  );
}
