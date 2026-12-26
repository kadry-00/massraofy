import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_card.dart';

/// Monthly spending total card with optional comparison pill (`22:721`).
class AnalyticsSummaryCard extends StatelessWidget {
  const AnalyticsSummaryCard({
    super.key,
    required this.totalSpending,
    this.comparisonLabel,
  });

  final double totalSpending;
  final String? comparisonLabel;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    final badgeBg = isDark
        ? AppColors.incomeContainerDark
        : AppColors.incomeContainerLight;
    final badgeFg = isDark
        ? AppColors.incomeContainerLight
        : AppColors.onIncomeContainerLight;

    return AppCard(
      padding: const EdgeInsets.all(AppConstants.spaceLg),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.monthlySpending,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: AppConstants.spaceXs),
                Text(
                  CurrencyFormatter.format(
                    totalSpending,
                    currencySymbol: l10n.currencyEgp,
                    showDecimals: true,
                  ),
                  style: textTheme.headlineMedium,
                ),
              ],
            ),
          ),
          if (comparisonLabel != null)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.spaceMd,
                vertical: AppConstants.spaceSm,
              ),
              decoration: BoxDecoration(
                color: badgeBg,
                borderRadius: BorderRadius.circular(AppConstants.radiusFull),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.trending_down_rounded, size: 14, color: badgeFg),
                  const SizedBox(width: AppConstants.spaceXs),
                  Text(
                    l10n.monthlyComparisonLabel(comparisonLabel!),
                    style: textTheme.labelSmall?.copyWith(
                      color: badgeFg,
                      fontWeight: FontWeight.w600,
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
