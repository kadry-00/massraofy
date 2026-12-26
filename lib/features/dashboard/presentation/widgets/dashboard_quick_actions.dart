import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Side-by-side Add Expense and Add Income quick action buttons.
class DashboardQuickActions extends StatelessWidget {
  const DashboardQuickActions({
    super.key,
    required this.onAddExpense,
    required this.onAddIncome,
  });

  final VoidCallback onAddExpense;
  final VoidCallback onAddIncome;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    return Row(
      children: [
        Expanded(
          child: _QuickActionButton(
            label: l10n.quickRecordExpense,
            icon: Icons.remove_circle_outline_rounded,
            backgroundColor: isDark
                ? AppColors.expenseContainerDark
                : AppColors.expenseContainerLight,
            foregroundColor: isDark
                ? AppColors.onExpenseContainerDark
                : AppColors.onExpenseContainerLight,
            onTap: onAddExpense,
          ),
        ),
        const SizedBox(width: AppConstants.spaceMd),
        Expanded(
          child: _QuickActionButton(
            label: l10n.addIncome,
            icon: Icons.add_circle_outline_rounded,
            backgroundColor: isDark
                ? AppColors.incomeContainerDark
                : AppColors.incomeContainerLight,
            foregroundColor: isDark
                ? AppColors.incomeContainerLight
                : AppColors.onIncomeContainerLight,
            onTap: onAddIncome,
          ),
        ),
      ],
    );
  }
}

class _QuickActionButton extends StatelessWidget {
  const _QuickActionButton({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final radius = BorderRadius.circular(AppConstants.radiusMd);

    return Material(
      color: backgroundColor,
      borderRadius: radius,
      child: InkWell(
        onTap: onTap,
        borderRadius: radius,
        child: SizedBox(
          height: AppConstants.buttonHeight,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 18, color: foregroundColor),
              const SizedBox(width: AppConstants.spaceSm),
              Flexible(
                child: Text(
                  label,
                  style: textTheme.labelLarge?.copyWith(color: foregroundColor),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
