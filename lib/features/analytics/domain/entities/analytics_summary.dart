import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Category slice for the Analytics donut breakdown and top categories list.
class CategoryBreakdownItem extends Equatable {
  const CategoryBreakdownItem({
    required this.name,
    required this.amount,
    required this.percentage,
    required this.color,
  });

  final String name;
  final double amount;
  final int percentage;
  final Color color;

  @override
  List<Object?> get props => [name, amount, percentage, color];
}

/// Single bar inside the Spending Trend chart.
class TrendBarItem extends Equatable {
  const TrendBarItem({
    required this.periodIndex,
    required this.value,
    this.isHighlighted = false,
  });

  final int periodIndex;
  final double value;
  final bool isHighlighted;

  @override
  List<Object?> get props => [periodIndex, value, isHighlighted];
}

/// Aggregated analytics model rendered on the Analytics screen.
class AnalyticsSummary extends Equatable {
  const AnalyticsSummary({
    this.totalSpending = 0,
    this.comparisonLabel,
    this.breakdown = const [],
    this.weeklyTrend = const [],
    this.monthlyTrend = const [],
    this.savingTip,
  });

  final double totalSpending;
  final String? comparisonLabel;
  final List<CategoryBreakdownItem> breakdown;
  final List<TrendBarItem> weeklyTrend;
  final List<TrendBarItem> monthlyTrend;
  final String? savingTip;

  @override
  List<Object?> get props => [
        totalSpending,
        comparisonLabel,
        breakdown,
        weeklyTrend,
        monthlyTrend,
        savingTip,
      ];
}
