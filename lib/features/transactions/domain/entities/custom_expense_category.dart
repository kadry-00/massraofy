import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'transaction_classification.dart';

class CustomExpenseCategory extends Equatable implements ExpenseClassification {
  const CustomExpenseCategory({required this.id, required this.name});

  @override
  final String id;

  @override
  final String name;

  @override
  IconData get icon => Icons.category_outlined;

  CustomExpenseCategory copyWith({String? name}) {
    return CustomExpenseCategory(id: id, name: name ?? this.name);
  }

  @override
  List<Object> get props => [id, name];
}
