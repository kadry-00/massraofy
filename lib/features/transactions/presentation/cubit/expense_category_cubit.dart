import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/custom_expense_category.dart';
import 'expense_category_state.dart';

enum CategoryMutationStatus { success, emptyName, duplicateName, notFound }

class CategoryMutationResult {
  const CategoryMutationResult(this.status, {this.category});

  final CategoryMutationStatus status;
  final CustomExpenseCategory? category;
}

class ExpenseCategoryCubit extends Cubit<ExpenseCategoryState> {
  ExpenseCategoryCubit() : super(ExpenseCategoryState());

  int _nextId = 0;

  CategoryMutationResult addCategory(String input) {
    final name = _normalizeName(input);
    if (name.isEmpty) {
      return const CategoryMutationResult(CategoryMutationStatus.emptyName);
    }
    if (_containsName(name)) {
      return const CategoryMutationResult(CategoryMutationStatus.duplicateName);
    }

    final category = CustomExpenseCategory(
      id: 'custom-expense-${DateTime.now().microsecondsSinceEpoch}-${_nextId++}',
      name: name,
    );
    emit(
      ExpenseCategoryState(
        customCategories: [...state.customCategories, category],
      ),
    );
    return CategoryMutationResult(
      CategoryMutationStatus.success,
      category: category,
    );
  }

  CategoryMutationResult renameCategory(String id, String input) {
    final name = _normalizeName(input);
    if (name.isEmpty) {
      return const CategoryMutationResult(CategoryMutationStatus.emptyName);
    }
    if (_containsName(name, excludingId: id)) {
      return const CategoryMutationResult(CategoryMutationStatus.duplicateName);
    }

    final index = state.customCategories.indexWhere(
      (category) => category.id == id,
    );
    if (index < 0) {
      return const CategoryMutationResult(CategoryMutationStatus.notFound);
    }

    final renamed = state.customCategories[index].copyWith(name: name);
    final categories = [...state.customCategories]..[index] = renamed;
    emit(ExpenseCategoryState(customCategories: categories));
    return CategoryMutationResult(
      CategoryMutationStatus.success,
      category: renamed,
    );
  }

  CategoryMutationStatus deleteCategory(String id) {
    final categories = state.customCategories
        .where((category) => category.id != id)
        .toList(growable: false);
    if (categories.length == state.customCategories.length) {
      return CategoryMutationStatus.notFound;
    }
    emit(ExpenseCategoryState(customCategories: categories));
    return CategoryMutationStatus.success;
  }

  bool _containsName(String name, {String? excludingId}) {
    final normalizedName = name.toLowerCase();
    return state.customCategories.any(
      (category) =>
          category.id != excludingId &&
          category.name.toLowerCase() == normalizedName,
    );
  }

  String _normalizeName(String input) {
    return input.trim().replaceAll(RegExp(r'\s+'), ' ');
  }
}
