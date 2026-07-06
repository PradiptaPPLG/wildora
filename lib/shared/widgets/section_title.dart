import 'package:flutter/material.dart';
import '../../core/constants/app_spacing.dart';
import '../../core/constants/app_typography.dart';

/// A standardized section title for grouping content.
class SectionTitle extends StatelessWidget {
  /// The title text.
  final String title;

  /// Optional subtitle text.
  final String? subtitle;

  /// Optional action widget (e.g., "See All" button).
  final Widget? action;

  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: AppTypography.headlineMedium,
              ),
            ),
            if (action != null) action!,
          ],
        ),
        if (subtitle != null) ...[
          const SizedBox(height: AppSpacing.xSmall),
          Text(
            subtitle!,
            style: AppTypography.bodyMedium,
          ),
        ],
        const SizedBox(height: AppSpacing.medium),
      ],
    );
  }
}
