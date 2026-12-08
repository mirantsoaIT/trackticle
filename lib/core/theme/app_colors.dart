import 'package:flutter/material.dart';

/// Centralized color palette for Trackticle.
abstract final class AppColors {
  // Brand palette
  static const Color white = Color(0xFFF5F7F8);
  static const Color greenYellow = Color(0xFFC2EE04);
  static const Color black = Color(0xFF252525);
  static const Color blackGreen = Color(0xFF1B2313);
  static const Color lightGrey = Color(0xFFEBEDE3);
  static const Color grey2 = Color(0xFF30322E);
  static const Color grey3 = Color(0xFFDADDD6);

  // Semantic roles
  static const Color primary = black;
  static const Color secondary = greenYellow;
  static const Color accent = greenYellow;

  static const Color background = blackGreen;
  static const Color surface = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFE2E6E9);

  static const Color textPrimary = black;
  static const Color textSecondary = Color(0xFF6B7280);

  static const Color success = Color(0xFF10B981);
  static const Color warning = greenYellow;
  static const Color error = Color(0xFFEF4444);
}

