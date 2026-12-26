import 'package:equatable/equatable.dart';

/// Immutable summary of a category's spending for the current month.
class CategorySpending extends Equatable {
  const CategorySpending({
    required this.nameKey,
    required this.amount,
  });

  final String nameKey;
  final double amount;

  @override
  List<Object?> get props => [nameKey, amount];
}

/// Lightweight transaction display item used on the Dashboard recent list.
class DashboardTransactionItem extends Equatable {
  const DashboardTransactionItem({
    required this.id,
    required this.title,
    required this.category,
    required this.subtitleTime,
    required this.amount,
    required this.isIncome,
  });

  final String id;
  final String title;
  final String category;
  final String subtitleTime;
  final double amount;
  final bool isIncome;

  @override
  List<Object?> get props => [id, title, category, subtitleTime, amount, isIncome];
}

/// Aggregated financial overview rendered by the Dashboard.
class DashboardSummary extends Equatable {
  const DashboardSummary({
    this.availableBalance = 0,
    this.totalIncome = 0,
    this.totalExpenses = 0,
    this.monthlyBudget = 0,
    this.topCategories = const [],
    this.recentTransactions = const [],
  });

  final double availableBalance;
  final double totalIncome;
  final double totalExpenses;
  final double monthlyBudget;
  final List<CategorySpending> topCategories;
  final List<DashboardTransactionItem> recentTransactions;

  double get spendingRatio {
    if (monthlyBudget <= 0) return 0;
    return (totalExpenses / monthlyBudget).clamp(0.0, 1.0);
  }

  int get spendingPercent => (spendingRatio * 100).round();

  double get remainingBudget =>
      (monthlyBudget - totalExpenses).clamp(0.0, double.infinity);

  @override
  List<Object?> get props => [
        availableBalance,
        totalIncome,
        totalExpenses,
        monthlyBudget,
        topCategories,
        recentTransactions,
      ];
}
