import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/analytics_summary.dart';

/// Displays the highest spending categories with horizontal progress bars.
class AnalyticsTopCategoriesCard extends StatelessWidget {
  const AnalyticsTopCategoriesCard({
    super.key,
    required this.categories,
    required this.totalSpending,
  });

  final List<CategoryBreakdownItem> categories;
  final double totalSpending;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(l10n.highestSpendingCategories, style: textTheme.titleLarge),
        const SizedBox(height: AppConstants.spaceMd),
        AppCard(
          padding: const EdgeInsets.all(AppConstants.spaceLg),
          child: categories.isEmpty
              ? Text(
                  l10n.noAnalyticsYet,
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                )
              : Column(
                  children: [
                    for (var i = 0; i < categories.length; i++) ...[
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(categories[i].name, style: textTheme.titleMedium),
                          Text(
                            CurrencyFormatter.format(
                              categories[i].amount,
                              currencySymbol: l10n.currencyEgp,
                            ),
                            style: textTheme.labelLarge,
                          ),
                        ],
                      ),
                      const SizedBox(height: AppConstants.spaceSm),
                      ClipRRect(
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusFull),
                        child: LinearProgressIndicator(
                          value: totalSpending <= 0
                              ? 0
                              : (categories[i].amount / totalSpending)
                                  .clamp(0.0, 1.0),
                          minHeight: 8,
                          backgroundColor: colorScheme.surfaceContainerHighest,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            categories[i].color,
                          ),
                        ),
                      ),
                      if (i < categories.length - 1)
                        const SizedBox(height: AppConstants.spaceLg),
                    ],
                  ],
                ),
        ),
      ],
    );
  }
}
