import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../app/app_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/app_dialog.dart';
import '../../../../core/widgets/app_empty_state.dart';
import '../../../dashboard/presentation/widgets/dashboard_bottom_nav.dart';
import '../../domain/entities/transaction_record.dart';
import '../cubit/transaction_history_cubit.dart';
import '../cubit/transaction_history_state.dart';
import '../widgets/history_filter_chips.dart';
import '../widgets/history_search_bar.dart';
import '../widgets/history_top_bar.dart';
import '../widgets/history_transaction_card.dart';

/// Transaction History screen matching Figma `22:501` (Light) & `22:1315` (Dark).
class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<TransactionHistoryCubit>(
      create: (_) => TransactionHistoryCubit(),
      child: const _TransactionHistoryView(),
    );
  }
}

class _TransactionHistoryView extends StatefulWidget {
  const _TransactionHistoryView();

  @override
  State<_TransactionHistoryView> createState() =>
      _TransactionHistoryViewState();
}

class _TransactionHistoryViewState extends State<_TransactionHistoryView> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Map<String, List<TransactionRecord>> _groupByDate(
    List<TransactionRecord> records,
    String locale,
  ) {
    final grouped = <String, List<TransactionRecord>>{};
    for (final record in records) {
      final key = DateFormat('MMM d', locale).format(record.dateTime);
      grouped.putIfAbsent(key, () => []).add(record);
    }
    return grouped;
  }

  Future<void> _confirmDelete(
    BuildContext context,
    TransactionRecord record,
  ) async {
    final l10n = context.l10n;
    final confirmed = await AppDialog.showConfirmation(
      context,
      title: l10n.deleteTransactionTitle,
      message: l10n.deleteTransactionMessage,
      confirmLabel: l10n.delete,
      cancelLabel: l10n.cancel,
      isDestructive: true,
      icon: Icons.delete_outline_rounded,
    );
    if (confirmed && context.mounted) {
      context.read<TransactionHistoryCubit>().deleteTransaction(record.id);
      context.showSnack(l10n.transactionDeleted);
    }
  }

  void _onSelectTab(BuildContext context, int index) {
    switch (index) {
      case 0:
        Navigator.of(context).pushReplacementNamed(AppRouter.dashboard);
      case 2:
        Navigator.of(context).pushReplacementNamed(AppRouter.analytics);
      case 3:
        Navigator.of(context).pushReplacementNamed(AppRouter.settings);
      default:
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final colorScheme = context.colorScheme;
    final isDark = context.isDarkMode;

    return BlocBuilder<TransactionHistoryCubit, TransactionHistoryState>(
      builder: (context, state) {
        final filtered = state.filteredTransactions;
        final locale = Localizations.localeOf(context).languageCode;
        final grouped = _groupByDate(filtered, locale);

        return Scaffold(
          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(
                AppConstants.pagePadding,
                AppConstants.spaceMd,
                AppConstants.pagePadding,
                0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const HistoryTopBar(),
                  const SizedBox(height: AppConstants.spaceLg),
                  HistorySearchBar(
                    controller: _searchController,
                    onChanged: (q) {
                      setState(() {});
                      context
                          .read<TransactionHistoryCubit>()
                          .updateSearchQuery(q);
                    },
                  ),
                  const SizedBox(height: AppConstants.spaceMd),
                  HistoryFilterChips(
                    selectedFilter: state.filter,
                    onSelected:
                        context.read<TransactionHistoryCubit>().setFilter,
                  ),
                  const SizedBox(height: AppConstants.spaceLg),
                  Expanded(
                    child: filtered.isEmpty
                        ? AppEmptyState(
                            icon: Icons.receipt_long_outlined,
                            title: state.transactions.isEmpty
                                ? l10n.noTransactionsYet
                                : l10n.noMatchingTransactions,
                            subtitle: state.transactions.isEmpty
                                ? l10n.noTransactionsSubtitle
                                : l10n.noMatchingSubtitle,
                            actionLabel: state.transactions.isEmpty
                                ? l10n.addExpense
                                : null,
                            onAction: state.transactions.isEmpty
                                ? () => Navigator.of(context).pushNamed(
                                      AppRouter.addTransaction,
                                      arguments: {'isExpense': true},
                                    )
                                : null,
                          )
                        : ListView(
                            padding: const EdgeInsets.only(
                              bottom: AppConstants.space3xl,
                            ),
                            children: [
                              for (final entry in grouped.entries) ...[
                                Builder(
                                  builder: (_) {
                                    final net = entry.value.fold<double>(
                                      0,
                                      (sum, tx) =>
                                          sum +
                                          (tx.isIncome ? tx.amount : -tx.amount),
                                    );
                                    final netColor = net >= 0
                                        ? (isDark
                                            ? AppColors.incomeDark
                                            : AppColors.incomeLight)
                                        : (isDark
                                            ? AppColors.expenseDark
                                            : AppColors.expenseLight);

                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: AppConstants.spaceSm,
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            entry.key,
                                            style:
                                                textTheme.labelMedium?.copyWith(
                                              color:
                                                  colorScheme.onSurfaceVariant,
                                            ),
                                          ),
                                          Text(
                                            CurrencyFormatter.formatSigned(
                                              net,
                                              isIncome: net >= 0,
                                              currencySymbol: l10n.currencyEgp,
                                            ),
                                            style:
                                                textTheme.labelMedium?.copyWith(
                                              color: netColor,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                for (final record in entry.value) ...[
                                  HistoryTransactionCard(
                                    record: record,
                                    onEdit: () =>
                                        Navigator.of(context).pushNamed(
                                      AppRouter.addTransaction,
                                      arguments: {
                                        'isExpense': !record.isIncome,
                                      },
                                    ),
                                    onDelete: () =>
                                        _confirmDelete(context, record),
                                  ),
                                  const SizedBox(height: AppConstants.spaceSm),
                                ],
                                const SizedBox(height: AppConstants.spaceMd),
                              ],
                            ],
                          ),
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: DashboardBottomNav(
            selectedIndex: 1,
            onSelectTab: (index) => _onSelectTab(context, index),
            onAddPressed: () => Navigator.of(context).pushNamed(
              AppRouter.addTransaction,
              arguments: {'isExpense': true},
            ),
          ),
        );
      },
    );
  }
}
