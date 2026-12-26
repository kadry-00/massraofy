import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/dashboard_summary.dart';

/// Single transaction row card used in Dashboard Recent Transactions.
class DashboardTransactionTile extends StatelessWidget {
  const DashboardTransactionTile({
    super.key,
    required this.item,
    this.onTap,
  });

  final DashboardTransactionItem item;
  final VoidCallback? onTap;

  String _classificationLabel(BuildContext context) {
    final l10n = context.l10n;
    if (item.isIncome) {
      return switch (item.category) {
        'salary' => l10n.incomeSourceSalary,
        'extraWork' => l10n.incomeSourceExtraWork,
        'freelance' => l10n.incomeSourceFreelance,
        'gift' => l10n.incomeSourceGift,
        'transfer' => l10n.incomeSourceTransfer,
        'sale' => l10n.incomeSourceSale,
        _ => l10n.incomeSourceOther,
      };
    }

    return switch (item.category) {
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
      _ => l10n.catOther,
    };
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final iconBg = item.isIncome
        ? (isDark
            ? AppColors.incomeContainerDark
            : AppColors.incomeContainerLight)
        : (isDark
            ? AppColors.expenseContainerDark
            : AppColors.expenseContainerLight);
    final iconFg = item.isIncome
        ? (isDark
            ? AppColors.incomeContainerLight
            : AppColors.onIncomeContainerLight)
        : (isDark
            ? AppColors.onExpenseContainerDark
            : AppColors.onExpenseContainerLight);
    final amountColor = item.isIncome
        ? (isDark ? AppColors.incomeDark : AppColors.incomeLight)
        : (isDark ? AppColors.expenseDark : AppColors.expenseLight);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppConstants.spaceMd),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: Icon(
              item.isIncome
                  ? Icons.work_outline_rounded
                  : Icons.shopping_bag_outlined,
              size: 20,
              color: iconFg,
            ),
          ),
          const SizedBox(width: AppConstants.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '${_classificationLabel(context)} • ${item.subtitleTime}',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.spaceSm),
          Text(
            CurrencyFormatter.formatSigned(
              item.amount,
              isIncome: item.isIncome,
              currencySymbol: context.l10n.currencyEgp,
            ),
            style: textTheme.labelLarge?.copyWith(color: amountColor),
          ),
        ],
      ),
    );
  }
}
