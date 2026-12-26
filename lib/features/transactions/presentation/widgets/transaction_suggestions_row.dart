import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';

/// Single quick-fill suggestion chip shown above the category grid.
class TransactionSuggestionChipData {
  const TransactionSuggestionChipData({
    required this.title,
    required this.amount,
  });

  final String title;
  final double amount;
}

/// Horizontal row of frequent expense/income suggestions (Figma `22:368`).
class TransactionSuggestionsRow extends StatelessWidget {
  const TransactionSuggestionsRow({
    super.key,
    required this.suggestions,
    required this.onSelect,
    required this.onViewAll,
  });

  final List<TransactionSuggestionChipData> suggestions;
  final ValueChanged<TransactionSuggestionChipData> onSelect;
  final VoidCallback onViewAll;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              l10n.frequentSuggestions,
              style: textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
              ),
            ),
            TextButton(
              onPressed: onViewAll,
              style: TextButton.styleFrom(
                foregroundColor: colorScheme.primary,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.viewAll,
                style: textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        if (suggestions.isNotEmpty) ...[
          const SizedBox(height: AppConstants.spaceSm),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                for (var i = 0; i < suggestions.length; i++) ...[
                  InkWell(
                    onTap: () => onSelect(suggestions[i]),
                    borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppConstants.spaceMd,
                        vertical: AppConstants.spaceSm,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.surface,
                        borderRadius:
                            BorderRadius.circular(AppConstants.radiusFull),
                        border: Border.all(color: colorScheme.outline),
                      ),
                      child: Text(
                        '${suggestions[i].title} • ${l10n.currencyEgp} ${suggestions[i].amount.toStringAsFixed(0)}',
                        style: textTheme.labelMedium,
                      ),
                    ),
                  ),
                  if (i < suggestions.length - 1)
                    const SizedBox(width: AppConstants.spaceSm),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
