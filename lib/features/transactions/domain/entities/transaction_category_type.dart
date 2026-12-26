import 'package:flutter/material.dart';

/// Supported built-in transaction categories matching Figma node `22:368`.
enum TransactionCategoryType {
  food('food', Icons.restaurant_rounded),
  groceries('groceries', Icons.shopping_bag_outlined),
  transport('transport', Icons.directions_car_outlined),
  bills('bills', Icons.receipt_long_outlined),
  health('health', Icons.medical_services_outlined),
  shopping('shopping', Icons.shopping_cart_outlined),
  salary('salary', Icons.payments_outlined),
  freelance('freelance', Icons.work_outline_rounded);

  const TransactionCategoryType(this.id, this.icon);

  final String id;
  final IconData icon;
}
