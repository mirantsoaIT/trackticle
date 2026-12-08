import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Reusable text input component with optional label, icons, and validation.
class AppInput extends StatelessWidget {
  const AppInput({
    super.key,
    this.controller,
    this.label,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.maxLines = 1,
    this.validator,
    this.onChanged,
    this.enabled = true,
    this.fillColor = AppColors.surface,
    this.textColor = AppColors.textPrimary,
    this.hintColor = AppColors.textSecondary,
    this.prefixIconColor = AppColors.textSecondary,
    this.borderColor = AppColors.border,
    this.focusedBorderColor = AppColors.primary,
    this.borderRadius = 48,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 14,
      vertical: 20,
    ),
  });

  /// Pre-styled dark pill search bar used across Trackticle pages.
  factory AppInput.searchBar({
    Key? key,
    TextEditingController? controller,
    String hintText = 'Rechercher...',
    ValueChanged<String>? onChanged,
    VoidCallback? onClear,
    bool showClear = false,
  }) {
    return AppInput(
      key: key,
      controller: controller,
      hintText: hintText,
      prefixIcon: Icons.search_rounded,
      fillColor: AppColors.grey2,
      textColor: AppColors.white,
      hintColor: AppColors.grey3.withValues(alpha: 0.5),
      prefixIconColor: AppColors.grey3.withValues(alpha: 0.65),
      borderColor: AppColors.white.withValues(alpha: 0.08),
      focusedBorderColor: AppColors.white.withValues(alpha: 0.16),
      borderRadius: 48,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 22,
      ),
      suffixIcon: showClear
          ? IconButton(
              icon: Icon(
                Icons.close_rounded,
                size: 18,
                color: AppColors.grey3.withValues(alpha: 0.7),
              ),
              onPressed: () {
                controller?.clear();
                onClear?.call();
              },
            )
          : null,
      onChanged: onChanged,
    );
  }

  final TextEditingController? controller;
  final String? label;
  final String? hintText;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;
  final bool obscureText;
  final int maxLines;
  final String? Function(String?)? validator;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final Color fillColor;
  final Color textColor;
  final Color hintColor;
  final Color prefixIconColor;
  final Color borderColor;
  final Color focusedBorderColor;
  final double borderRadius;
  final EdgeInsetsGeometry contentPadding;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 6),
        ],
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          maxLines: maxLines,
          validator: validator,
          onChanged: onChanged,
          enabled: enabled,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          style: TextStyle(color: textColor, fontSize: 14),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: TextStyle(color: hintColor, fontSize: 16),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: prefixIconColor, size: 20)
                : null,
            suffixIcon: suffixIcon,
            filled: true,
            fillColor: fillColor,
            contentPadding: contentPadding,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(color: focusedBorderColor, width: 1.5),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: const BorderSide(color: AppColors.error),
            ),
          ),
        ),
      ],
    );
  }
}

