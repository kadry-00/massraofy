import 'package:equatable/equatable.dart';

import '../../domain/entities/transaction_record.dart';

enum HistoryFilter { all, expenses, income, groceries }

class TransactionHistoryState extends Equatable {
  const TransactionHistoryState({
    this.transactions = const [],
    this.searchQuery = '',
    this.filter = HistoryFilter.all,
  });

  final List<TransactionRecord> transactions;
  final String searchQuery;
  final HistoryFilter filter;

  List<TransactionRecord> get filteredTransactions {
    final query = searchQuery.trim().toLowerCase();
    return transactions.where((tx) {
      final matchesFilter = switch (filter) {
        HistoryFilter.all => true,
        HistoryFilter.expenses => !tx.isIncome,
        HistoryFilter.income => tx.isIncome,
        HistoryFilter.groceries => tx.category.id == 'groceries',
      };
      final matchesQuery = query.isEmpty ||
          tx.title.toLowerCase().contains(query) ||
          tx.category.id.toLowerCase().contains(query);
      return matchesFilter && matchesQuery;
    }).toList();
  }

  TransactionHistoryState copyWith({
    List<TransactionRecord>? transactions,
    String? searchQuery,
    HistoryFilter? filter,
  }) {
    return TransactionHistoryState(
      transactions: transactions ?? this.transactions,
      searchQuery: searchQuery ?? this.searchQuery,
      filter: filter ?? this.filter,
    );
  }

  @override
  List<Object?> get props => [transactions, searchQuery, filter];
}
