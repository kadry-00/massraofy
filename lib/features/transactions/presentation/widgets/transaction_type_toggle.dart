import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';

/// Segmented Expense / Income toggle matching Figma `22:368` & `22:1182`.
class TransactionTypeToggle extends StatelessWidget {
  const TransactionTypeToggle({
    super.key,
    required this.isExpense,
    required this.onChanged,
  });

  final bool isExpense;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    final expenseActiveBg =
        isDark ? AppColors.expenseDark : AppColors.expenseLight;
    final expenseActiveFg =
        isDark ? AppColors.lightTextPrimary : AppColors.white;

    final incomeActiveBg =
        isDark ? AppColors.incomeDark : AppColors.incomeLight;
    final incomeActiveFg =
        isDark ? AppColors.lightTextPrimary : AppColors.white;

    return Container(
      padding: const EdgeInsets.all(AppConstants.spaceXs),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colorScheme.outline),
      ),
      child: Row(
        children: [
          Expanded(
            child: _SegmentButton(
              label: l10n.expense,
              isSelected: isExpense,
              activeBackground: expenseActiveBg,
              activeForeground: expenseActiveFg,
              onTap: () => onChanged(true),
            ),
          ),
          const SizedBox(width: AppConstants.spaceXs),
          Expanded(
            child: _SegmentButton(
              label: l10n.income,
              isSelected: !isExpense,
              activeBackground: incomeActiveBg,
              activeForeground: incomeActiveFg,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.isSelected,
    required this.activeBackground,
    required this.activeForeground,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color activeBackground;
  final Color activeForeground;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.animFast,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected ? activeBackground : AppColors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
        child: Text(
          label,
          style: textTheme.labelLarge?.copyWith(
            color: isSelected
                ? activeForeground
                : colorScheme.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
