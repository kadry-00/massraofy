import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/suggestion_item.dart';

/// Wrap grid of Most Used Categories pills (`22:892` & `22:1706`).
class SuggestionsCategoryChips extends StatelessWidget {
  const SuggestionsCategoryChips({
    super.key,
    required this.categories,
    this.onTap,
  });

  final List<FrequentCategoryItem> categories;
  final ValueChanged<FrequentCategoryItem>? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l10n.mostUsedCategories, style: textTheme.titleLarge),
        const SizedBox(height: AppConstants.spaceMd),
        Wrap(
          spacing: AppConstants.spaceSm,
          runSpacing: AppConstants.spaceSm,
          children: [
            for (final item in categories)
              InkWell(
                onTap: onTap != null ? () => onTap!(item) : null,
                borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.spaceMd,
                    vertical: AppConstants.spaceSm,
                  ),
                  decoration: BoxDecoration(
                    color: item.isTop
                        ? colorScheme.primaryContainer
                        : colorScheme.surface,
                    borderRadius:
                        BorderRadius.circular(AppConstants.radiusFull),
                    border: Border.all(
                      color: item.isTop
                          ? colorScheme.primaryContainer
                          : colorScheme.outline,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        size: 16,
                        color: item.isTop
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.primary,
                      ),
                      const SizedBox(width: AppConstants.spaceSm),
                      Text(
                        '${item.name} (${item.count})',
                        style: textTheme.labelMedium?.copyWith(
                          color: item.isTop
                              ? colorScheme.onPrimaryContainer
                              : colorScheme.onSurface,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ],
    );
  }
}
