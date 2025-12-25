import 'package:flutter/material.dart';

/// GoStream color palette - Neutral/White Glassmorphism
class AppColors {
  AppColors._();

  // Glass Colors (for transparent glassmorphism)
  static Color glassWhite = Colors.white.withValues(alpha: 0.12);
  static Color glassWhiteLight = Colors.white.withValues(alpha: 0.08);
  static Color glassWhiteMedium = Colors.white.withValues(alpha: 0.15);
  static Color glassWhiteHeavy = Colors.white.withValues(alpha: 0.20);

  // Border Colors
  static Color borderLight = Colors.white.withValues(alpha: 0.15);
  static Color borderMedium = Colors.white.withValues(alpha: 0.25);
  static Color borderHeavy = Colors.white.withValues(alpha: 0.35);

  // Text Colors
  static const textPrimary = Colors.white;
  static Color textSecondary = Colors.white.withValues(alpha: 0.7);
  static Color textMuted = Colors.white.withValues(alpha: 0.5);

  // Glow Colors
  static Color glowWhite = Colors.white.withValues(alpha: 0.3);
  static Color glowSoft = Colors.white.withValues(alpha: 0.15);

  // Particle Colors
  static List<Color> get particleColors => [
        Colors.white.withValues(alpha: 0.3),
        Colors.white.withValues(alpha: 0.2),
        Colors.white.withValues(alpha: 0.15),
      ];

  // Shadows
  static List<BoxShadow> get glassShadow => [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.3),
          blurRadius: 30,
          spreadRadius: 0,
        ),
      ];

  static List<BoxShadow> get glowShadow => [
        BoxShadow(
          color: Colors.white.withValues(alpha: 0.1),
          blurRadius: 20,
          spreadRadius: 0,
        ),
      ];
}
