import 'package:flutter_bloc/flutter_bloc.dart';

import 'transaction_history_state.dart';

/// Manages search, filtering, and deletion on Transaction History.
///
/// Ready to be wired to Drift + SQLite in the local database phase.
class TransactionHistoryCubit extends Cubit<TransactionHistoryState> {
  TransactionHistoryCubit() : super(const TransactionHistoryState());

  void updateSearchQuery(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  void setFilter(HistoryFilter filter) {
    emit(state.copyWith(filter: filter));
  }

  void deleteTransaction(String id) {
    final updated = state.transactions.where((tx) => tx.id != id).toList();
    emit(state.copyWith(transactions: updated));
  }
}
