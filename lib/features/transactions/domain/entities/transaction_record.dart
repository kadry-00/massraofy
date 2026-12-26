import 'package:equatable/equatable.dart';

import 'transaction_category_type.dart';

/// Domain entity representing a stored financial transaction.
class TransactionRecord extends Equatable {
  const TransactionRecord({
    required this.id,
    required this.title,
    required this.amount,
    required this.isIncome,
    required this.category,
    required this.dateTime,
    this.notes,
  });

  final String id;
  final String title;
  final double amount;
  final bool isIncome;
  final TransactionCategoryType category;
  final DateTime dateTime;
  final String? notes;

  @override
  List<Object?> get props => [id, title, amount, isIncome, category, dateTime, notes];
}
