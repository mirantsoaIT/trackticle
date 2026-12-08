import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import 'circle_icon_button.dart';

/// Centralized configuration for all icon buttons used across Trackticle.
class AppIconButton extends StatelessWidget {
  const AppIconButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.size = 44,
    this.iconSize = 20,
    this.backgroundColor = AppColors.surface,
    this.iconColor = AppColors.black,
    this.borderColor = AppColors.border,
  });

  /// Back navigation icon button.
  const AppIconButton.back({
    super.key,
    this.onTap,
    this.size = 44,
    this.iconSize = 20,
    this.backgroundColor = AppColors.surface,
    this.iconColor = AppColors.black,
    this.borderColor = AppColors.border,
  }) : icon = Icons.chevron_left;

  /// Search icon button.
  const AppIconButton.search({
    super.key,
    this.onTap,
    this.size = 44,
    this.iconSize = 20,
    this.backgroundColor = AppColors.surface,
    this.iconColor = AppColors.black,
    this.borderColor = AppColors.border,
  }) : icon = Icons.search;

  /// Receipt / manifest document icon button.
  const AppIconButton.receipt({
    super.key,
    this.onTap,
    this.size = 44,
    this.iconSize = 20,
    this.backgroundColor = AppColors.surface,
    this.iconColor = AppColors.black,
    this.borderColor = AppColors.border,
  }) : icon = Icons.receipt_long_outlined;

  /// Top-right diagonal arrow icon button (e.g. open card details).
  const AppIconButton.arrowTopRight({
    super.key,
    this.onTap,
    this.size = 38,
    this.iconSize = 18,
    this.backgroundColor = AppColors.greenYellow,
    this.iconColor = AppColors.black,
    this.borderColor,
  }) : icon = Icons.north_east;

  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final double iconSize;
  final Color backgroundColor;
  final Color iconColor;
  final Color? borderColor;

  @override
  Widget build(BuildContext context) {
    return CircleIconButton(
      icon: icon,
      onTap: onTap,
      size: size,
      iconSize: iconSize,
      backgroundColor: backgroundColor,
      iconColor: iconColor,
      borderColor: borderColor,
    );
  }
}

