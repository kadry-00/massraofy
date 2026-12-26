import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/transaction_category_type.dart';

/// 4-column selectable category grid matching Figma `22:368` & `22:1182`.
class TransactionCategoryGrid extends StatelessWidget {
  const TransactionCategoryGrid({
    super.key,
    required this.selectedCategory,
    required this.onSelect,
  });

  final TransactionCategoryType selectedCategory;
  final ValueChanged<TransactionCategoryType> onSelect;

  String _label(BuildContext context, TransactionCategoryType type) {
    final l10n = context.l10n;
    return switch (type) {
      TransactionCategoryType.food => l10n.catFood,
      TransactionCategoryType.groceries => l10n.catGroceries,
      TransactionCategoryType.transport => l10n.catTransport,
      TransactionCategoryType.bills => l10n.catBills,
      TransactionCategoryType.health => l10n.catHealth,
      TransactionCategoryType.shopping => l10n.catShopping,
      TransactionCategoryType.salary => l10n.catSalary,
      TransactionCategoryType.freelance => l10n.catFreelance,
    };
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;
    final l10n = context.l10n;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.category,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: TransactionCategoryType.values.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            mainAxisSpacing: AppConstants.spaceSm,
            crossAxisSpacing: AppConstants.spaceSm,
            childAspectRatio: 1.05,
          ),
          itemBuilder: (context, index) {
            final category = TransactionCategoryType.values[index];
            final isSelected = category == selectedCategory;

            return InkWell(
              onTap: () => onSelect(category),
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
              child: AnimatedContainer(
                duration: AppConstants.animFast,
                decoration: BoxDecoration(
                  color: isSelected
                      ? colorScheme.primaryContainer
                      : colorScheme.surface,
                  borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                  border: Border.all(
                    color: isSelected
                        ? colorScheme.primary
                        : colorScheme.outline,
                    width: isSelected ? 1.5 : 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      category.icon,
                      size: 20,
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurface,
                    ),
                    const SizedBox(height: AppConstants.spaceXs),
                    Text(
                      _label(context, category),
                      style: textTheme.labelSmall?.copyWith(
                        color: isSelected
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSurface,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}
