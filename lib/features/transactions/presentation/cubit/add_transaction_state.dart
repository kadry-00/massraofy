import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import '../../domain/entities/transaction_category_type.dart';

enum AddTransactionStatus { editing, saving, saved, failure }

class AddTransactionState extends Equatable {
  const AddTransactionState({
    this.isExpense = true,
    this.selectedCategory = TransactionCategoryType.food,
    required this.selectedDate,
    required this.selectedTime,
    this.status = AddTransactionStatus.editing,
    this.errorMessage,
  });

  final bool isExpense;
  final TransactionCategoryType selectedCategory;
  final DateTime selectedDate;
  final TimeOfDay selectedTime;
  final AddTransactionStatus status;
  final String? errorMessage;

  AddTransactionState copyWith({
    bool? isExpense,
    TransactionCategoryType? selectedCategory,
    DateTime? selectedDate,
    TimeOfDay? selectedTime,
    AddTransactionStatus? status,
    String? errorMessage,
  }) {
    return AddTransactionState(
      isExpense: isExpense ?? this.isExpense,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime ?? this.selectedTime,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
        isExpense,
        selectedCategory,
        selectedDate,
        selectedTime,
        status,
        errorMessage,
      ];
}
