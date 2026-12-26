import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

/// Frequently used category chip displayed on Smart Suggestions.
class FrequentCategoryItem extends Equatable {
  const FrequentCategoryItem({
    required this.name,
    required this.count,
    required this.icon,
    this.isTop = false,
  });

  final String name;
  final int count;
  final IconData icon;
  final bool isTop;

  @override
  List<Object?> get props => [name, count, icon, isTop];
}

/// Locally learned recurring expense suggestion item.
class SuggestionItem extends Equatable {
  const SuggestionItem({
    required this.title,
    required this.category,
    required this.amount,
    required this.count,
    required this.icon,
  });

  final String title;
  final String category;
  final double amount;
  final int count;
  final IconData icon;

  @override
  List<Object?> get props => [title, category, amount, count, icon];
}
