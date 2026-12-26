import 'package:equatable/equatable.dart';

import 'transaction_classification.dart';

enum TransactionType { income, expense }

/// Domain entity representing a stored financial transaction.
class TransactionRecord extends Equatable {
  const TransactionRecord({
    required this.id,
    required this.type,
    required this.description,
    required this.amount,
    required this.classification,
    required this.dateTime,
    this.notes,
  }) : assert(
         type == TransactionType.income
             ? classification is IncomeClassification
             : classification is ExpenseClassification,
       ),
       assert(type == TransactionType.income || description != null);

  final String id;
  final TransactionType type;
  final String? description;
  final double amount;
  final TransactionClassification classification;
  final DateTime dateTime;
  final String? notes;

  bool get isIncome => type == TransactionType.income;
  String get title => description ?? classification.name;
  String get classificationId => classification.id;
  String get classificationName => classification.name;
  String? get categoryId => isIncome ? null : classification.id;
  String? get categoryName => isIncome ? null : classification.name;

  @override
  List<Object?> get props => [
    id,
    type,
    description,
    amount,
    classification,
    dateTime,
    notes,
  ];
}
