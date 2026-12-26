import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Central rounded illustration card for an onboarding step (Figma `26:2010`).
class OnboardingIllustrationCard extends StatelessWidget {
  const OnboardingIllustrationCard({
    super.key,
    required this.icon,
    required this.badgeIcon,
    required this.badgeLabel,
  });

  final IconData icon;
  final IconData badgeIcon;
  final String badgeLabel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final isDark = context.isDarkMode;

    final badgeBg = isDark
        ? AppColors.incomeContainerDark
        : AppColors.incomeContainerLight;
    final badgeFg = isDark
        ? AppColors.incomeContainerLight
        : AppColors.onIncomeContainerLight;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.space3xl),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.circular(AppConstants.radiusXl),
        border: Border.all(color: colorScheme.outline),
        boxShadow: [
          BoxShadow(
            color: colorScheme.onSurface.withValues(alpha: isDark ? 0.16 : 0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(AppConstants.radiusXl),
            ),
            child: Icon(
              icon,
              size: 32,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(height: AppConstants.spaceLg),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.spaceLg,
              vertical: AppConstants.spaceSm,
            ),
            decoration: BoxDecoration(
              color: badgeBg,
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(badgeIcon, size: 14, color: badgeFg),
                const SizedBox(width: AppConstants.spaceSm),
                Text(
                  badgeLabel,
                  style: textTheme.labelMedium?.copyWith(color: badgeFg),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
