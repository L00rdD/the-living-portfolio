import 'package:flutter/material.dart';

@immutable
class ThemeEffects extends ThemeExtension<ThemeEffects> {
  // Background
  final LinearGradient backgroundGradient;

  // Glass / surfaces
  final LinearGradient glassGradient;

  // Glows
  final BoxShadow softGlow;
  final BoxShadow focusGlow;

  const ThemeEffects({
    required this.backgroundGradient,
    required this.glassGradient,
    required this.softGlow,
    required this.focusGlow,
  });

  @override
  ThemeEffects copyWith({
    LinearGradient? backgroundGradient,
    LinearGradient? glassGradient,
    BoxShadow? softGlow,
    BoxShadow? focusGlow,
  }) {
    return ThemeEffects(
      backgroundGradient: backgroundGradient ?? this.backgroundGradient,
      glassGradient: glassGradient ?? this.glassGradient,
      softGlow: softGlow ?? this.softGlow,
      focusGlow: focusGlow ?? this.focusGlow,
    );
  }

  @override
  ThemeEffects lerp(
    ThemeExtension<ThemeEffects>? other,
    double t,
  ) {
    if (other is! ThemeEffects) return this;

    return ThemeEffects(
      backgroundGradient: LinearGradient.lerp(
        backgroundGradient,
        other.backgroundGradient,
        t,
      )!,
      glassGradient: LinearGradient.lerp(
        glassGradient,
        other.glassGradient,
        t,
      )!,
      softGlow: BoxShadow.lerp(softGlow, other.softGlow, t)!,
      focusGlow: BoxShadow.lerp(focusGlow, other.focusGlow, t)!,
    );
  }
}
