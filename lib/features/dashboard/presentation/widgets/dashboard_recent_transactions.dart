import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../domain/entities/dashboard_summary.dart';
import 'dashboard_transaction_tile.dart';

/// Recent Transactions section header, list, and empty state fallback.
class DashboardRecentTransactions extends StatelessWidget {
  const DashboardRecentTransactions({
    super.key,
    required this.transactions,
    required this.onSeeAll,
    required this.onAddExpense,
  });

  final List<DashboardTransactionItem> transactions;
  final VoidCallback onSeeAll;
  final VoidCallback onAddExpense;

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
            Text(l10n.recentTransactions, style: textTheme.titleLarge),
            TextButton(
              onPressed: onSeeAll,
              style: TextButton.styleFrom(
                foregroundColor: colorScheme.primary,
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: Text(
                l10n.seeAll,
                style: textTheme.labelLarge?.copyWith(
                  color: colorScheme.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.spaceMd),
        if (transactions.isEmpty)
          AppEmptyState(
            icon: Icons.receipt_long_outlined,
            title: l10n.noTransactionsYet,
            subtitle: l10n.noTransactionsSubtitle,
            actionLabel: l10n.addExpense,
            onAction: onAddExpense,
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: transactions.length,
            separatorBuilder: (_, _) =>
                const SizedBox(height: AppConstants.spaceMd),
            itemBuilder: (_, index) =>
                DashboardTransactionTile(item: transactions[index]),
          ),
      ],
    );
  }
}
