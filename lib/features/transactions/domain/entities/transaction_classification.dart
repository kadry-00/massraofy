import 'package:flutter/material.dart';

abstract interface class TransactionClassification {
  String get id;
  IconData get icon;
  String get name;
}

abstract interface class ExpenseClassification
    implements TransactionClassification {}

abstract interface class IncomeClassification
    implements TransactionClassification {}
