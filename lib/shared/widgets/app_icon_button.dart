import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';

/// A styled icon button for the Wildora design system.
class AppIconButton extends StatelessWidget {
  /// The icon to display.
  final IconData icon;

  /// Callback when the button is pressed.
  final VoidCallback? onPressed;

  /// Background color of the button.
  final Color? backgroundColor;

  /// Color of the icon.
  final Color? iconColor;

  /// Whether the button is circular or rounded square.
  final bool isCircular;

  /// Size of the icon.
  final double iconSize;

  const AppIconButton({
    super.key,
    required this.icon,
    this.onPressed,
    this.backgroundColor,
    this.iconColor,
    this.isCircular = true,
    this.iconSize = 20,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor ?? AppColors.primary.withOpacity(0.1),
      shape: isCircular ? const CircleBorder() : RoundedRectangleBorder(borderRadius: AppRadius.brMd),
      child: InkWell(
        onPressed: onPressed,
        customBorder: isCircular ? const CircleBorder() : RoundedRectangleBorder(borderRadius: AppRadius.brMd),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Icon(
            icon,
            color: iconColor ?? AppColors.primary,
            size: iconSize,
          ),
        ),
      ),
    );
  }
}
