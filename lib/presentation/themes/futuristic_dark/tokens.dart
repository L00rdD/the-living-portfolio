import 'package:flutter/material.dart';

class FuturisticDarkTokens {
  // Spacing
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  // Radius
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;

  // Motion
  static const Duration fast = Duration(milliseconds: 150);
  static const Duration normal = Duration(milliseconds: 300);
  static const Duration slow = Duration(milliseconds: 600);

  // Shadow
  static const BoxShadow cardShadow = BoxShadow(
    color: Color(0x73000000),
    blurRadius: 40,
    offset: Offset(0, 10),
  );
}
