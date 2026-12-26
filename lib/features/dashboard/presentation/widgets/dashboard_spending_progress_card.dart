import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/dashboard_summary.dart';

/// Monthly spending progress bar card with top-category chips.
class DashboardSpendingProgressCard extends StatelessWidget {
  const DashboardSpendingProgressCard({
    super.key,
    required this.summary,
  });

  final DashboardSummary summary;

  String _categoryLabel(BuildContext context, String key) {
    final l10n = context.l10n;
    return switch (key) {
      'food' => l10n.catFood,
      'transport' => l10n.catTransport,
      'shopping' => l10n.catShopping,
      'bills' => l10n.catBills,
      'rent' => l10n.catRent,
      'education' => l10n.catEducation,
      'health' => l10n.catHealth,
      'entertainment' => l10n.catEntertainment,
      'subscriptions' => l10n.catSubscriptions,
      'personal' => l10n.catPersonal,
      'other' => l10n.catOther,
      _ => key,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final currency = l10n.currencyEgp;
    final leftColor = context.isDarkMode
        ? AppColors.incomeDark
        : AppColors.incomeLight;

    return AppCard(
      padding: const EdgeInsets.all(AppConstants.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.monthlySpendingProgress,
                style: textTheme.titleMedium,
              ),
              Text(
                '${summary.spendingPercent}%',
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceSm),
          Text(
            l10n.monthlyBudget,
            style: textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: AppConstants.spaceMd),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            child: LinearProgressIndicator(
              value: summary.spendingRatio,
              minHeight: 12,
              backgroundColor: colorScheme.surfaceContainerHighest,
              valueColor: AlwaysStoppedAnimation<Color>(colorScheme.secondary),
            ),
          ),
          const SizedBox(height: AppConstants.spaceMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.spentOfBudget(
                  CurrencyFormatter.format(
                    summary.totalExpenses,
                    currencySymbol: currency,
                  ),
                  CurrencyFormatter.format(
                    summary.monthlyBudget,
                    currencySymbol: currency,
                  ),
                ),
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                l10n.amountLeft(
                  CurrencyFormatter.format(
                    summary.remainingBudget,
                    currencySymbol: currency,
                  ),
                ),
                style: textTheme.labelMedium?.copyWith(color: leftColor),
              ),
            ],
          ),
          if (summary.topCategories.isNotEmpty) ...[
            const SizedBox(height: AppConstants.spaceLg),
            Divider(color: colorScheme.outline, height: 1),
            const SizedBox(height: AppConstants.spaceMd),
            Row(
              children: [
                for (var i = 0; i < summary.topCategories.length; i++) ...[
                  Expanded(
                    child: _CategoryChip(
                      label: _categoryLabel(
                        context,
                        summary.topCategories[i].nameKey,
                      ),
                      amount: CurrencyFormatter.format(
                        summary.topCategories[i].amount,
                        currencySymbol: currency,
                      ),
                    ),
                  ),
                  if (i < summary.topCategories.length - 1)
                    const SizedBox(width: AppConstants.spaceSm),
                ],
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.amount,
  });

  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.spaceSm,
        vertical: AppConstants.spaceSm,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: textTheme.labelSmall,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 2),
          Text(
            amount,
            style: textTheme.labelMedium,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
