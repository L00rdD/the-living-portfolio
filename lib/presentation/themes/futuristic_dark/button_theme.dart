import 'package:flutter/material.dart';

const double _radius = 14;

final ElevatedButtonThemeData futuristicDarkElevatedButtonTheme =
    ElevatedButtonThemeData(
  style: ButtonStyle(
    elevation: const WidgetStatePropertyAll(0),
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 20, vertical: 14),
    ),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_radius),
      ),
    ),
    textStyle: const WidgetStatePropertyAll(
      TextStyle(
        fontWeight: FontWeight.w600,
        letterSpacing: 0.2,
      ),
    ),
    backgroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return Colors.grey.shade800;
      }
      return null; // ← use ColorScheme.primaryContainer
    }),
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return Colors.grey.shade500;
      }
      return null; // ← use ColorScheme.onPrimaryContainer
    }),
  ),
);

final OutlinedButtonThemeData futuristicDarkOutlinedButtonTheme =
    OutlinedButtonThemeData(
  style: ButtonStyle(
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 18, vertical: 14),
    ),
    shape: WidgetStatePropertyAll(
      RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(_radius),
      ),
    ),
    textStyle: const WidgetStatePropertyAll(
      TextStyle(
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
    ),
    side: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return BorderSide(
          color: Colors.grey.shade700,
          width: 1,
        );
      }
      return null; // ← use ColorScheme.outline
    }),
  ),
);

final TextButtonThemeData futuristicDarkTextButtonTheme = TextButtonThemeData(
  style: ButtonStyle(
    padding: const WidgetStatePropertyAll(
      EdgeInsets.symmetric(horizontal: 12, vertical: 12),
    ),
    textStyle: const WidgetStatePropertyAll(
      TextStyle(
        fontWeight: FontWeight.w500,
        letterSpacing: 0.2,
      ),
    ),
    foregroundColor: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.disabled)) {
        return Colors.grey.shade600;
      }
      return null; // ← use ColorScheme.primary
    }),
  ),
);
