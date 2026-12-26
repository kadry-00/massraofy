import 'package:flutter_test/flutter_test.dart';
import 'package:masroofy/features/transactions/domain/entities/income_source_type.dart';
import 'package:masroofy/features/transactions/domain/entities/transaction_record.dart';
import 'package:masroofy/features/transactions/presentation/cubit/add_transaction_cubit.dart';
import 'package:masroofy/features/transactions/presentation/cubit/expense_category_cubit.dart';

void main() {
  test('custom categories trim names and reject duplicates', () {
    final cubit = ExpenseCategoryCubit();
    addTearDown(cubit.close);

    final added = cubit.addCategory('  صيانة   العربية  ');
    expect(added.status, CategoryMutationStatus.success);
    expect(added.category?.name, 'صيانة العربية');

    final duplicate = cubit.addCategory(' صيانة العربية ');
    expect(duplicate.status, CategoryMutationStatus.duplicateName);
    expect(cubit.state.customCategories, hasLength(1));
  });

  test('custom categories can be renamed and deleted without changing IDs', () {
    final cubit = ExpenseCategoryCubit();
    addTearDown(cubit.close);

    final added = cubit.addCategory('هدايا');
    final id = added.category!.id;

    final renamed = cubit.renameCategory(id, '  مصاريف السفر  ');
    expect(renamed.status, CategoryMutationStatus.success);
    expect(renamed.category?.id, id);
    expect(renamed.category?.name, 'مصاريف السفر');

    final deleted = cubit.deleteCategory(id);
    expect(deleted, CategoryMutationStatus.success);
    expect(cubit.state.customCategories, isEmpty);
  });

  test(
    'transaction records keep expense descriptions and income sources distinct',
    () {
      final categories = ExpenseCategoryCubit();
      addTearDown(categories.close);
      final category = categories.addCategory('صيانة العربية').category!;

      final expenseForm = AddTransactionCubit();
      addTearDown(expenseForm.close);
      expenseForm.selectExpenseCategory(category);
      final expense = expenseForm.markSaved(
        amount: 500,
        description: 'تغيير زيت العربية',
        notes: null,
      );

      expect(expense.type, TransactionType.expense);
      expect(expense.categoryId, category.id);
      expect(expense.categoryName, 'صيانة العربية');
      expect(expense.description, 'تغيير زيت العربية');
      expect(expense.amount, 500);

      final incomeForm = AddTransactionCubit(initialIsExpense: false);
      addTearDown(incomeForm.close);
      incomeForm.selectIncomeSource(IncomeSourceType.other);
      incomeForm.updateCustomIncomeSourceName('  مكافأة  ');
      final income = incomeForm.markSaved(
        amount: 1500,
        description: null,
        notes: null,
      );

      expect(income.type, TransactionType.income);
      expect(income.categoryId, isNull);
      expect(income.classificationName, 'مكافأة');
      expect(income.description, isNull);
    },
  );
}
