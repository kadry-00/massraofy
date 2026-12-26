import 'package:equatable/equatable.dart';

import '../../domain/entities/custom_expense_category.dart';

class ExpenseCategoryState extends Equatable {
  ExpenseCategoryState({
    List<CustomExpenseCategory> customCategories = const [],
  }) : customCategories = List.unmodifiable(customCategories);

  final List<CustomExpenseCategory> customCategories;

  @override
  List<Object> get props => [customCategories];
}
