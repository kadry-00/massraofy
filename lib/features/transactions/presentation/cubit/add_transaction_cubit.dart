import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/custom_income_source.dart';
import '../../domain/entities/transaction_classification.dart';
import '../../domain/entities/income_source_type.dart';
import '../../domain/entities/transaction_category_type.dart';
import '../../domain/entities/transaction_record.dart';
import 'add_transaction_state.dart';

/// Manages Add Transaction form selections and save state.
class AddTransactionCubit extends Cubit<AddTransactionState> {
  AddTransactionCubit({bool initialIsExpense = true})
    : super(
        AddTransactionState(
          isExpense: initialIsExpense,
          selectedDate: DateTime.now(),
        ),
      );

  void selectExpenseCategory(ExpenseClassification category) {
    emit(state.copyWith(selectedExpenseCategory: category));
  }

  void selectIncomeSource(IncomeSourceType source) {
    emit(state.copyWith(selectedIncomeSource: source));
  }

  void updateCustomIncomeSourceName(String name) {
    emit(state.copyWith(customIncomeSourceName: name));
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  TransactionRecord markSaved({
    required double amount,
    required String? description,
    required String? notes,
    ExpenseClassification? expenseCategory,
  }) {
    final TransactionClassification classification;
    final String? transactionDescription;
    if (state.isExpense) {
      final category = expenseCategory ?? state.selectedExpenseCategory;
      if (category == TransactionCategoryType.other) {
        throw StateError('A custom expense category must be confirmed first.');
      }
      final trimmedDescription = description?.trim();
      if (trimmedDescription == null || trimmedDescription.isEmpty) {
        throw StateError('An expense description is required.');
      }
      classification = category;
      transactionDescription = trimmedDescription;
    } else {
      if (state.selectedIncomeSource == IncomeSourceType.other) {
        final name = state.customIncomeSourceName.trim();
        if (name.isEmpty) {
          throw StateError('A custom income source is required.');
        }
        classification = CustomIncomeSource(
          id: 'custom-income-${name.toLowerCase()}',
          name: name,
        );
      } else {
        classification = state.selectedIncomeSource;
      }
      transactionDescription = null;
    }

    final trimmedNotes = notes?.trim();
    final transaction = TransactionRecord(
      id: 'transaction-${DateTime.now().microsecondsSinceEpoch}',
      type: state.isExpense ? TransactionType.expense : TransactionType.income,
      classification: classification,
      description: transactionDescription,
      amount: amount,
      dateTime: state.selectedDate,
      notes: trimmedNotes == null || trimmedNotes.isEmpty ? null : trimmedNotes,
    );
    emit(
      state.copyWith(
        status: AddTransactionStatus.saved,
        savedTransaction: transaction,
      ),
    );
    return transaction;
  }
}
