import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_typography.dart';

/// A standardized text field for the Wildora design system.
class AppTextField extends StatelessWidget {
  /// Label text displayed above or inside the field.
  final String? label;

  /// Hint text displayed inside the field.
  final String? hint;

  /// Icon to show at the start of the field.
  final IconData? prefixIcon;

  /// Icon to show at the end of the field.
  final Widget? suffixIcon;

  /// Whether the text should be obscured (e.g., for passwords).
  final bool obscureText;

  /// Controller for the text field.
  final TextEditingController? controller;

  /// Validation logic.
  final String? Function(String?)? validator;

  /// Type of keyboard to display.
  final TextInputType keyboardType;

  const AppTextField({
    super.key,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.obscureText = false,
    this.controller,
    this.validator,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (label != null) ...[
          Text(
            label!,
            style: AppTypography.labelLarge,
          ),
          const SizedBox(height: AppSpacing.small),
        ],
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          keyboardType: keyboardType,
          style: AppTypography.bodyLarge.copyWith(color: AppColors.textPrimary),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppColors.textSecondary) : null,
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}
