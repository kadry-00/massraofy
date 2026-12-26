import 'package:equatable/equatable.dart';

import '../../domain/entities/transaction_classification.dart';
import '../../domain/entities/income_source_type.dart';
import '../../domain/entities/transaction_category_type.dart';
import '../../domain/entities/transaction_record.dart';

enum AddTransactionStatus { editing, saving, saved, failure }

class AddTransactionState extends Equatable {
  const AddTransactionState({
    this.isExpense = true,
    this.selectedExpenseCategory = TransactionCategoryType.food,
    this.selectedIncomeSource = IncomeSourceType.salary,
    this.customIncomeSourceName = '',
    required this.selectedDate,
    this.status = AddTransactionStatus.editing,
    this.errorMessage,
    this.savedTransaction,
  });

  final bool isExpense;
  final ExpenseClassification selectedExpenseCategory;
  final IncomeSourceType selectedIncomeSource;
  final String customIncomeSourceName;
  final DateTime selectedDate;
  final AddTransactionStatus status;
  final String? errorMessage;
  final TransactionRecord? savedTransaction;

  AddTransactionState copyWith({
    bool? isExpense,
    ExpenseClassification? selectedExpenseCategory,
    IncomeSourceType? selectedIncomeSource,
    String? customIncomeSourceName,
    DateTime? selectedDate,
    AddTransactionStatus? status,
    String? errorMessage,
    TransactionRecord? savedTransaction,
  }) {
    return AddTransactionState(
      isExpense: isExpense ?? this.isExpense,
      selectedExpenseCategory:
          selectedExpenseCategory ?? this.selectedExpenseCategory,
      selectedIncomeSource: selectedIncomeSource ?? this.selectedIncomeSource,
      customIncomeSourceName:
          customIncomeSourceName ?? this.customIncomeSourceName,
      selectedDate: selectedDate ?? this.selectedDate,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      savedTransaction: savedTransaction ?? this.savedTransaction,
    );
  }

  @override
  List<Object?> get props => [
    isExpense,
    selectedExpenseCategory,
    selectedIncomeSource,
    customIncomeSourceName,
    selectedDate,
    status,
    errorMessage,
    savedTransaction,
  ];
}
