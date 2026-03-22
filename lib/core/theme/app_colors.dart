import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Background
  static const Color backgroundDark = Color(0xFF0A0E1A);
  static const Color backgroundMedium = Color(0xFF111827);
  static const Color backgroundCard = Color(0xFF1C2333);

  // Accent / Primary
  static const Color accentGreen = Color(0xFF00E676);
  static const Color accentGreenDark = Color(0xFF00B248);
  static const Color accentGreenLight = Color(0xFFB9F6CA);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB0BEC5);
  static const Color textHint = Color(0xFF546E7A);
  static const Color textError = Color(0xFFEF5350);

  // Glass / Border
  static const Color glassBorder = Color(0x33FFFFFF);
  static const Color glassBackground = Color(0x1AFFFFFF);
  static const Color glassSurface = Color(0x26FFFFFF);

  // Divider
  static const Color divider = Color(0xFF263238);

  // Social
  static const Color googleRed = Color(0xFFDB4437);
  static const Color appleDark = Color(0xFFFFFFFF);

  // Gradient stops
  static const List<Color> backgroundGradient = [
    Color(0xFF0A0E1A),
    Color(0xFF0D1B2A),
    Color(0xFF0A1628),
  ];

  static const List<Color> accentGradient = [
    Color(0xFF00E676),
    Color(0xFF1DE9B6),
  ];
}
