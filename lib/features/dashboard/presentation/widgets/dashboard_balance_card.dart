import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';

/// Hero emerald balance card displaying available balance, income, and expenses.
class DashboardBalanceCard extends StatelessWidget {
  const DashboardBalanceCard({
    super.key,
    required this.availableBalance,
    required this.totalIncome,
    required this.totalExpenses,
  });

  final double availableBalance;
  final double totalIncome;
  final double totalExpenses;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;
    final currency = l10n.currencyEgp;

    final cardColor = isDark ? AppColors.primaryContainerDark : AppColors.primary;
    final incomeBadgeBg = AppColors.incomeContainerLight;
    final incomeBadgeFg = AppColors.onIncomeContainerLight;
    final expenseBadgeBg = AppColors.expenseContainerLight;
    final expenseBadgeFg = AppColors.onExpenseContainerLight;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.space2xl),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusXl),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                l10n.availableBalance,
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.white.withValues(alpha: 0.88),
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spaceSm,
                  vertical: AppConstants.spaceXs,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryContainerLight,
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.offline_pin_outlined,
                      size: 13,
                      color: AppColors.onPrimaryContainerLight,
                    ),
                    const SizedBox(width: AppConstants.spaceXs),
                    Text(
                      l10n.offline,
                      style: textTheme.labelSmall?.copyWith(
                        color: AppColors.onPrimaryContainerLight,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceMd),
          Text(
            CurrencyFormatter.format(
              availableBalance,
              currencySymbol: currency,
              showDecimals: true,
            ),
            style: textTheme.displayLarge?.copyWith(color: AppColors.white),
          ),
          const SizedBox(height: AppConstants.spaceLg),
          Divider(color: AppColors.white.withValues(alpha: 0.18), height: 1),
          const SizedBox(height: AppConstants.spaceLg),
          Row(
            children: [
              Expanded(
                child: _BalanceSplitItem(
                  icon: Icons.south_west_rounded,
                  iconBackground: incomeBadgeBg,
                  iconColor: incomeBadgeFg,
                  label: l10n.income,
                  amount: CurrencyFormatter.format(
                    totalIncome,
                    currencySymbol: currency,
                  ),
                ),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: _BalanceSplitItem(
                  icon: Icons.north_east_rounded,
                  iconBackground: expenseBadgeBg,
                  iconColor: expenseBadgeFg,
                  label: l10n.expenses,
                  amount: CurrencyFormatter.format(
                    totalExpenses,
                    currencySymbol: currency,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _BalanceSplitItem extends StatelessWidget {
  const _BalanceSplitItem({
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.label,
    required this.amount,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String label;
  final String amount;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    return Row(
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: iconBackground,
            shape: BoxShape.circle,
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: AppConstants.spaceSm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: textTheme.bodySmall?.copyWith(
                  color: AppColors.white.withValues(alpha: 0.8),
                ),
              ),
              Text(
                amount,
                style: textTheme.titleMedium?.copyWith(color: AppColors.white),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
