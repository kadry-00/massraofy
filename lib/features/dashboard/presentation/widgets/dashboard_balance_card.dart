import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';

/// Hero balance card matching Figma Light (`22:8`) and Dark (`22:188`).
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

    final cardColor = isDark ? AppColors.darkSurface : AppColors.primary;
    final borderColor = isDark ? AppColors.darkBorder : AppColors.transparent;
    final primaryText = isDark ? AppColors.darkTextPrimary : AppColors.white;
    final secondaryText = isDark
        ? AppColors.darkTextSecondary
        : AppColors.white.withValues(alpha: 0.84);
    final dividerColor = isDark
        ? AppColors.darkBorder
        : AppColors.white.withValues(alpha: 0.18);

    final offlineBg = isDark
        ? AppColors.primaryContainerDark
        : AppColors.primaryContainerLight;
    final offlineFg = isDark
        ? AppColors.onPrimaryContainerDark
        : AppColors.onPrimaryContainerLight;

    final incomeBadgeBg = isDark
        ? AppColors.incomeContainerDark
        : AppColors.incomeContainerLight;
    final incomeBadgeFg = isDark
        ? AppColors.incomeContainerLight
        : AppColors.onIncomeContainerLight;

    final expenseBadgeBg = isDark
        ? AppColors.expenseContainerDark
        : AppColors.expenseContainerLight;
    final expenseBadgeFg = isDark
        ? AppColors.onExpenseContainerDark
        : AppColors.onExpenseContainerLight;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.space2xl),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusXl),
        border: Border.all(color: borderColor),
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
                  color: secondaryText,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.spaceSm,
                  vertical: AppConstants.spaceXs,
                ),
                decoration: BoxDecoration(
                  color: offlineBg,
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.offline_pin_outlined,
                      size: 13,
                      color: offlineFg,
                    ),
                    const SizedBox(width: AppConstants.spaceXs),
                    Text(
                      l10n.offline,
                      style: textTheme.labelSmall?.copyWith(
                        color: offlineFg,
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
            style: textTheme.displayLarge?.copyWith(color: primaryText),
          ),
          const SizedBox(height: AppConstants.spaceLg),
          Divider(color: dividerColor, height: 1),
          const SizedBox(height: AppConstants.spaceLg),
          Row(
            children: [
              Expanded(
                child: _BalanceSplitItem(
                  icon: Icons.south_west_rounded,
                  iconBackground: incomeBadgeBg,
                  iconColor: incomeBadgeFg,
                  label: l10n.income,
                  labelColor: secondaryText,
                  amount: CurrencyFormatter.format(
                    totalIncome,
                    currencySymbol: currency,
                  ),
                  amountColor: primaryText,
                ),
              ),
              const SizedBox(width: AppConstants.spaceMd),
              Expanded(
                child: _BalanceSplitItem(
                  icon: Icons.north_east_rounded,
                  iconBackground: expenseBadgeBg,
                  iconColor: expenseBadgeFg,
                  label: l10n.expenses,
                  labelColor: secondaryText,
                  amount: CurrencyFormatter.format(
                    totalExpenses,
                    currencySymbol: currency,
                  ),
                  amountColor: primaryText,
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
    required this.labelColor,
    required this.amount,
    required this.amountColor,
  });

  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String label;
  final Color labelColor;
  final String amount;
  final Color amountColor;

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
                style: textTheme.bodySmall?.copyWith(color: labelColor),
              ),
              Text(
                amount,
                style: textTheme.titleMedium?.copyWith(color: amountColor),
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
