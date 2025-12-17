import 'package:flutter/material.dart';

import 'button_theme.dart';
import 'color_scheme.dart';
import 'effects.dart';
import 'text_theme.dart';

ThemeData futuristicDarkTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: futuristicDarkColorScheme,
    textTheme: futuristicDarkTextTheme(),
    elevatedButtonTheme: futuristicDarkElevatedButtonTheme,
    outlinedButtonTheme: futuristicDarkOutlinedButtonTheme,
    textButtonTheme: futuristicDarkTextButtonTheme,
    scaffoldBackgroundColor: Colors.transparent,
    extensions: const <ThemeExtension<dynamic>>[
      futuristicDarkEffects,
    ],
  );
}
