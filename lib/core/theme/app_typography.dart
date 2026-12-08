import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Centralized typography configuration for Trackticle.
abstract final class AppTypography {
  /// Display / big title font: Zalando Sans Expanded.
  static TextStyle bigTitle({
    double fontSize = 24,
    FontWeight fontWeight = FontWeight.w700,
    Color color = AppColors.textPrimary,
    double? letterSpacing,
  }) {
    return GoogleFonts.zalandoSansExpanded(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      letterSpacing: letterSpacing,
    );
  }

  /// Base body & UI font: Prompt.
  static TextStyle textBase({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double? height,
  }) {
    return GoogleFonts.prompt(
      fontSize: fontSize,
      fontWeight: fontWeight,
      color: color,
      height: height,
    );
  }

  static TextStyle _titleStyle(TextStyle? base) =>
      GoogleFonts.zalandoSansExpanded(
        textStyle: base,
        fontWeight: FontWeight.w700,
        color: AppColors.textPrimary,
      );

  static TextStyle _baseStyle(TextStyle? base) => GoogleFonts.prompt(
        textStyle: base,
        color: AppColors.textPrimary,
      );

  /// Builds the app-wide Material [TextTheme] using Prompt as base
  /// and Zalando Sans Expanded for display/headline/big title styles.
  static TextTheme textTheme(TextTheme base) {
    return base.copyWith(
      displayLarge: _titleStyle(base.displayLarge),
      displayMedium: _titleStyle(base.displayMedium),
      displaySmall: _titleStyle(base.displaySmall),
      headlineLarge: _titleStyle(base.headlineLarge),
      headlineMedium: _titleStyle(base.headlineMedium),
      headlineSmall: _titleStyle(base.headlineSmall),
      titleLarge: _titleStyle(base.titleLarge),
      titleMedium: _baseStyle(base.titleMedium),
      titleSmall: _baseStyle(base.titleSmall),
      bodyLarge: _baseStyle(base.bodyLarge),
      bodyMedium: _baseStyle(base.bodyMedium),
      bodySmall: _baseStyle(base.bodySmall),
      labelLarge: _baseStyle(base.labelLarge),
      labelMedium: _baseStyle(base.labelMedium),
      labelSmall: _baseStyle(base.labelSmall),
    );
  }
}
