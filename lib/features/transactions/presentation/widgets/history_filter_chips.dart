import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../cubit/transaction_history_state.dart';

/// Horizontal filter chips row matching Figma `22:501` & `22:1315`.
class HistoryFilterChips extends StatelessWidget {
  const HistoryFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onSelected,
  });

  final HistoryFilter selectedFilter;
  final ValueChanged<HistoryFilter> onSelected;

  String _label(BuildContext context, HistoryFilter filter) {
    final l10n = context.l10n;
    return switch (filter) {
      HistoryFilter.all => l10n.filterAll,
      HistoryFilter.expenses => l10n.expenses,
      HistoryFilter.income => l10n.income,
      HistoryFilter.groceries => l10n.catGroceries,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (var i = 0; i < HistoryFilter.values.length; i++) ...[
            Builder(
              builder: (_) {
                final filter = HistoryFilter.values[i];
                final isSelected = filter == selectedFilter;
                return InkWell(
                  onTap: () => onSelected(filter),
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                  child: AnimatedContainer(
                    duration: AppConstants.animFast,
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.spaceLg,
                      vertical: AppConstants.spaceSm,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? colorScheme.primary
                          : colorScheme.surface,
                      borderRadius:
                          BorderRadius.circular(AppConstants.radiusFull),
                      border: Border.all(
                        color: isSelected
                            ? colorScheme.primary
                            : colorScheme.outline,
                      ),
                    ),
                    child: Text(
                      _label(context, filter),
                      style: textTheme.labelMedium?.copyWith(
                        color: isSelected
                            ? colorScheme.onPrimary
                            : colorScheme.onSurface,
                      ),
                    ),
                  ),
                );
              },
            ),
            if (i < HistoryFilter.values.length - 1)
              const SizedBox(width: AppConstants.spaceSm),
          ],
        ],
      ),
    );
  }
}
