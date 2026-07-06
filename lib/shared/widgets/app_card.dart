import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_radius.dart';
import '../../core/constants/app_shadows.dart';

/// A standardized card component for the Wildora design system.
class AppCard extends StatelessWidget {
  /// The content to display inside the card.
  final Widget child;

  /// Padding around the child.
  final EdgeInsetsGeometry? padding;

  /// Background color of the card.
  final Color? color;

  /// Border radius of the card.
  final BorderRadius? borderRadius;

  /// Whether to show a border.
  final bool showBorder;

  /// Whether to show a shadow.
  final bool showShadow;

  /// Callback when the card is tapped.
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.color,
    this.borderRadius,
    this.showBorder = true,
    this.showShadow = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? AppColors.surface,
        borderRadius: borderRadius ?? AppRadius.brLg,
        border: showBorder ? Border.all(color: AppColors.border) : null,
        boxShadow: showShadow ? AppShadows.small : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius as BorderRadius? ?? AppRadius.brLg,
          child: Padding(
            padding: padding ?? const EdgeInsets.all(16.0),
            child: child,
          ),
        ),
      ),
    );
  }
}
