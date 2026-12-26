import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/transaction_category_type.dart';
import 'add_transaction_state.dart';

/// Manages Add Transaction form selections and save state.
class AddTransactionCubit extends Cubit<AddTransactionState> {
  AddTransactionCubit({bool initialIsExpense = true})
    : super(
        AddTransactionState(
          isExpense: initialIsExpense,
          selectedCategory: initialIsExpense
              ? TransactionCategoryType.food
              : TransactionCategoryType.salary,
          selectedDate: DateTime.now(),
          selectedTime: TimeOfDay.now(),
        ),
      );

  void setTransactionType({required bool isExpense}) {
    emit(state.copyWith(isExpense: isExpense, status: AddTransactionStatus.editing));
  }

  void selectCategory(TransactionCategoryType category) {
    emit(state.copyWith(selectedCategory: category));
  }

  void selectDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  void selectTime(TimeOfDay time) {
    emit(state.copyWith(selectedTime: time));
  }

  void markSaved() {
    emit(state.copyWith(status: AddTransactionStatus.saved));
  }
}
