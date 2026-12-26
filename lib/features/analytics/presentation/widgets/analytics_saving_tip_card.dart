import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Warm tinted Smart Saving Tip banner matching Figma `22:721` & `22:1535`.
class AnalyticsSavingTipCard extends StatelessWidget {
  const AnalyticsSavingTipCard({
    super.key,
    required this.tip,
  });

  final String tip;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    final bg = isDark
        ? AppColors.warningContainerDark
        : AppColors.warningContainerLight;
    final fg = isDark
        ? AppColors.onWarningContainerDark
        : AppColors.onWarningContainerLight;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.spaceLg),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.lightbulb_outline_rounded, size: 22, color: fg),
          const SizedBox(width: AppConstants.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.smartSavingTip,
                  style: textTheme.titleMedium?.copyWith(color: fg),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  tip,
                  style: textTheme.bodyMedium?.copyWith(
                    color: fg.withValues(alpha: 0.9),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
