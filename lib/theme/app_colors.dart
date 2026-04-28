import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Base
  static const Color background = Color(0xFF0B0512);
  static const Color surface = Color(0xFF150A24);
  static const Color surfaceElevated = Color(0xFF1E1133);
  static const Color border = Color(0xFF2A1B45);

  // Brand
  static const Color primary = Color(0xFF8A4DFF);
  static const Color primaryDark = Color(0xFF5B2BD9);
  static const Color accent = Color(0xFF00E0C6);

  // Text
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFFB7A8D6);
  static const Color textMuted = Color(0xFF6E5E8C);

  // Status
  static const Color success = Color(0xFF2ED49C);
  static const Color danger = Color(0xFFFF5C7A);
  static const Color warning = Color(0xFFFFC857);

  // Gradients
  static const LinearGradient backgroundGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF120726), Color(0xFF06030D)],
  );

  static const LinearGradient cardGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFF3D1A78), Color(0xFF7A38C8)],
  );

  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [Color(0xFF8A4DFF), Color(0xFF5B2BD9)],
  );

  static const LinearGradient splashGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF1A0A33),
      Color(0xFF0B0512),
      Color(0xFF000000),
    ],
  );
}
