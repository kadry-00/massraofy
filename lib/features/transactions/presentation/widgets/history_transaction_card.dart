import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_card.dart';
import '../../domain/entities/income_source_type.dart';
import '../../domain/entities/transaction_category_type.dart';
import '../../domain/entities/transaction_record.dart';

/// Transaction row card with edit & delete actions matching Figma `22:501`.
class HistoryTransactionCard extends StatelessWidget {
  const HistoryTransactionCard({
    super.key,
    required this.record,
    required this.onEdit,
    required this.onDelete,
  });

  final TransactionRecord record;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;

    final iconBg = record.isIncome
        ? (isDark
              ? AppColors.incomeContainerDark
              : AppColors.incomeContainerLight)
        : (isDark
              ? AppColors.expenseContainerDark
              : AppColors.expenseContainerLight);
    final iconFg = record.isIncome
        ? (isDark
              ? AppColors.incomeContainerLight
              : AppColors.onIncomeContainerLight)
        : (isDark
              ? AppColors.onExpenseContainerDark
              : AppColors.onExpenseContainerLight);
    final amountColor = record.isIncome
        ? (isDark ? AppColors.incomeDark : AppColors.incomeLight)
        : (isDark ? AppColors.expenseDark : AppColors.expenseLight);

    final locale = Localizations.localeOf(context).languageCode;
    final timeLabel = DateFormat('h:mm a', locale).format(record.dateTime);
    final l10n = context.l10n;
    final classificationLabel = switch (record.classification) {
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
      IncomeSourceType.salary => l10n.incomeSourceSalary,
      IncomeSourceType.extraWork => l10n.incomeSourceExtraWork,
      IncomeSourceType.freelance => l10n.incomeSourceFreelance,
      IncomeSourceType.gift => l10n.incomeSourceGift,
      IncomeSourceType.transfer => l10n.incomeSourceTransfer,
      IncomeSourceType.sale => l10n.incomeSourceSale,
      IncomeSourceType.other => l10n.incomeSourceOther,
      _ => record.classificationName,
    };

    return AppCard(
      padding: const EdgeInsets.all(AppConstants.spaceMd),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: iconBg,
              borderRadius: BorderRadius.circular(AppConstants.radiusMd),
            ),
            child: Icon(record.classification.icon, size: 20, color: iconFg),
          ),
          const SizedBox(width: AppConstants.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  record.title,
                  style: textTheme.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  '$classificationLabel • $timeLabel',
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: AppConstants.spaceSm),
          Text(
            CurrencyFormatter.formatSigned(
              record.amount,
              isIncome: record.isIncome,
              currencySymbol: context.l10n.currencyEgp,
            ),
            style: textTheme.labelLarge?.copyWith(color: amountColor),
          ),
          IconButton(
            onPressed: onEdit,
            tooltip: context.l10n.edit,
            icon: Icon(
              Icons.edit_outlined,
              size: 18,
              color: colorScheme.onSurfaceVariant,
            ),
            visualDensity: VisualDensity.compact,
          ),
          IconButton(
            onPressed: onDelete,
            tooltip: context.l10n.delete,
            icon: Icon(
              Icons.delete_outline_rounded,
              size: 18,
              color: colorScheme.onSurfaceVariant,
            ),
            visualDensity: VisualDensity.compact,
          ),
        ],
      ),
    );
  }
}
