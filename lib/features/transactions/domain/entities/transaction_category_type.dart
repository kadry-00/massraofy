import 'package:flutter/material.dart';

import 'transaction_classification.dart';

/// Supported built-in transaction categories matching Figma node `22:368`.
enum TransactionCategoryType implements ExpenseClassification {
  food('food', Icons.restaurant_rounded),
  transport('transport', Icons.directions_car_outlined),
  shopping('shopping', Icons.shopping_cart_outlined),
  bills('bills', Icons.receipt_long_outlined),
  rent('rent', Icons.home_outlined),
  education('education', Icons.school_outlined),
  health('health', Icons.medical_services_outlined),
  entertainment('entertainment', Icons.movie_outlined),
  subscriptions('subscriptions', Icons.subscriptions_outlined),
  personal('personal', Icons.person_outline_rounded),
  other('other', Icons.more_horiz_rounded);

  const TransactionCategoryType(this.id, this.icon);

  @override
  final String id;

  @override
  final IconData icon;

  @override
  String get name => id;
}
