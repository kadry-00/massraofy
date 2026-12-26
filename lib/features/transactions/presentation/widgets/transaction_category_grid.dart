import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/entities/custom_expense_category.dart';
import '../../domain/entities/income_source_type.dart';
import '../../domain/entities/transaction_category_type.dart';
import '../../domain/entities/transaction_classification.dart';

class TransactionCategoryGrid extends StatelessWidget {
  const TransactionCategoryGrid({
    super.key,
    required this.selectedCategory,
    required this.customCategories,
    required this.onSelect,
    required this.onManageCategories,
  });

  final ExpenseClassification selectedCategory;
  final List<CustomExpenseCategory> customCategories;
  final ValueChanged<ExpenseClassification> onSelect;
  final VoidCallback onManageCategories;

  String _label(BuildContext context, ExpenseClassification category) {
    final l10n = context.l10n;
    if (category is CustomExpenseCategory) return category.name;

    return switch (category) {
      TransactionCategoryType.food => l10n.catFood,
      TransactionCategoryType.transport => l10n.catTransport,
      TransactionCategoryType.shopping => l10n.catShopping,
      TransactionCategoryType.bills => l10n.catBills,
      TransactionCategoryType.rent => l10n.catRent,
      TransactionCategoryType.education => l10n.catEducation,
      TransactionCategoryType.health => l10n.catHealth,
      TransactionCategoryType.entertainment => l10n.catEntertainment,
      TransactionCategoryType.subscriptions => l10n.catSubscriptions,
      TransactionCategoryType.personal => l10n.catPersonal,
      TransactionCategoryType.other => l10n.catOther,
      _ => category.name,
    };
  }

  @override
  Widget build(BuildContext context) {
    return _TransactionClassificationGrid<ExpenseClassification>(
      title: context.l10n.expenseCategoryQuestion,
      options: [...TransactionCategoryType.values, ...customCategories],
      selected: selectedCategory,
      labelFor: (category) => _label(context, category),
      onSelect: onSelect,
      footer: Align(
        alignment: AlignmentDirectional.centerStart,
        child: TextButton.icon(
          onPressed: onManageCategories,
          icon: const Icon(Icons.tune_rounded, size: 18),
          label: Text(context.l10n.manageCustomCategories),
        ),
      ),
    );
  }
}

class IncomeSourceGrid extends StatelessWidget {
  const IncomeSourceGrid({
    super.key,
    required this.selectedSource,
    required this.onSelect,
  });

  final IncomeSourceType selectedSource;
  final ValueChanged<IncomeSourceType> onSelect;

  String _label(BuildContext context, IncomeSourceType source) {
    final l10n = context.l10n;
    return switch (source) {
      IncomeSourceType.salary => l10n.incomeSourceSalary,
      IncomeSourceType.extraWork => l10n.incomeSourceExtraWork,
      IncomeSourceType.freelance => l10n.incomeSourceFreelance,
      IncomeSourceType.gift => l10n.incomeSourceGift,
      IncomeSourceType.transfer => l10n.incomeSourceTransfer,
      IncomeSourceType.sale => l10n.incomeSourceSale,
      IncomeSourceType.other => l10n.incomeSourceOther,
    };
  }

  @override
  Widget build(BuildContext context) {
    return _TransactionClassificationGrid<IncomeSourceType>(
      title: context.l10n.incomeSourceQuestion,
      options: IncomeSourceType.values,
      selected: selectedSource,
      labelFor: (source) => _label(context, source),
      onSelect: onSelect,
    );
  }
}

class _TransactionClassificationGrid<T extends TransactionClassification>
    extends StatelessWidget {
  const _TransactionClassificationGrid({
    required this.title,
    required this.options,
    required this.selected,
    required this.labelFor,
    required this.onSelect,
    this.footer,
  });

  final String title;
  final List<T> options;
  final T selected;
  final String Function(T) labelFor;
  final ValueChanged<T> onSelect;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final textTheme = context.textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: AppConstants.spaceSm),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: options.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: AppConstants.spaceSm,
            crossAxisSpacing: AppConstants.spaceSm,
            childAspectRatio: 1.15,
          ),
          itemBuilder: (context, index) {
            final option = options[index];
            final isSelected = option.id == selected.id;

            return InkWell(
              onTap: () => onSelect(option),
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
                      option.icon,
                      size: 20,
                      color: isSelected
                          ? colorScheme.onPrimaryContainer
                          : colorScheme.onSurface,
                    ),
                    const SizedBox(height: AppConstants.spaceXs),
                    Text(
                      labelFor(option),
                      style: textTheme.labelSmall?.copyWith(
                        color: isSelected
                            ? colorScheme.onPrimaryContainer
                            : colorScheme.onSurface,
                        fontWeight: isSelected
                            ? FontWeight.w600
                            : FontWeight.w500,
                      ),
                      maxLines: 2,
                      textAlign: TextAlign.center,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        if (footer != null) ...[
          const SizedBox(height: AppConstants.spaceSm),
          footer!,
        ],
      ],
    );
  }
}
