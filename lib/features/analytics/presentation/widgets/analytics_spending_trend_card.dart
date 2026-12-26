import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/analytics_summary.dart';
import '../cubit/analytics_state.dart';

/// Weekly / Monthly rounded bar chart card matching Figma `22:721` & `22:1535`.
class AnalyticsSpendingTrendCard extends StatelessWidget {
  const AnalyticsSpendingTrendCard({
    super.key,
    required this.selectedPeriod,
    required this.bars,
    required this.onPeriodChanged,
  });

  final TrendPeriod selectedPeriod;
  final List<TrendBarItem> bars;
  final ValueChanged<TrendPeriod> onPeriodChanged;

  String _barLabel(BuildContext context, int periodIndex) {
    if (selectedPeriod == TrendPeriod.monthly) {
      return context.l10n.weekOfMonth(periodIndex);
    }

    final locale = Localizations.localeOf(context).languageCode;
    final monday = DateTime(2024, 1, 1);
    return DateFormat.E(locale)
        .format(monday.add(Duration(days: periodIndex - 1)));
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;
    final isDark = context.isDarkMode;

    final maxValue = bars.fold<double>(
      1,
      (max, b) => b.value > max ? b.value : max,
    );

    return AppCard(
      padding: const EdgeInsets.all(AppConstants.spaceLg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(l10n.spendingTrend, style: textTheme.titleMedium),
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _PeriodChip(
                      label: l10n.weekly,
                      isSelected: selectedPeriod == TrendPeriod.weekly,
                      onTap: () => onPeriodChanged(TrendPeriod.weekly),
                    ),
                    _PeriodChip(
                      label: l10n.monthly,
                      isSelected: selectedPeriod == TrendPeriod.monthly,
                      onTap: () => onPeriodChanged(TrendPeriod.monthly),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.spaceXl),
          SizedBox(
            height: 132,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                for (final bar in bars)
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: FractionallySizedBox(
                                heightFactor: bar.value <= 0
                                    ? 0.08
                                    : (bar.value / maxValue).clamp(0.12, 1.0),
                                child: Container(
                                  width: double.infinity,
                                  decoration: BoxDecoration(
                                    color: bar.isHighlighted
                                        ? colorScheme.secondary
                                        : (isDark
                                            ? AppColors.primaryContainerDark
                                            : AppColors.secondaryMutedLight),
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(
                                        AppConstants.radiusSm,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: AppConstants.spaceSm),
                          Text(
                            _barLabel(context, bar.periodIndex),
                            style: textTheme.labelSmall?.copyWith(
                              color: bar.isHighlighted
                                  ? colorScheme.primary
                                  : colorScheme.onSurfaceVariant,
                              fontWeight: bar.isHighlighted
                                  ? FontWeight.w700
                                  : FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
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

class _PeriodChip extends StatelessWidget {
  const _PeriodChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.animFast,
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.spaceMd,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: isSelected ? colorScheme.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        ),
        child: Text(
          label,
          style: textTheme.labelSmall?.copyWith(
            color: isSelected
                ? colorScheme.onPrimary
                : colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
