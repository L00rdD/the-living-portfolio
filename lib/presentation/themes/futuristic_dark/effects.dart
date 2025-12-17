import 'package:flutter/material.dart';
import '../theme_effects.dart';

const ThemeEffects futuristicDarkEffects = ThemeEffects(
  backgroundGradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color(0xFF0B1020),
      Color(0xFF101933),
      Color(0xFF0B0E14),
    ],
  ),

  glassGradient: LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      Color.fromRGBO(255, 255, 255, 0.06),
      Color.fromRGBO(255, 255, 255, 0.015),
    ],
  ),

  // 🔴 NEON PINK (EDGE-FOCUSED)
  softGlow: BoxShadow(
    color: Color(0x66FF5C8A), // saturated neon pink
    blurRadius: 12,
    spreadRadius: -6, // ⬅️ KEY: pulls glow to the edge
  ),

  focusGlow: BoxShadow(
    color: Color(0xAAFF5C8A),
    blurRadius: 18,
    spreadRadius: -4,
  ),
);
