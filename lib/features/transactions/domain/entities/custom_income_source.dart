import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

import 'transaction_classification.dart';

class CustomIncomeSource extends Equatable implements IncomeClassification {
  const CustomIncomeSource({required this.id, required this.name});

  @override
  final String id;

  @override
  final String name;

  @override
  IconData get icon => Icons.add_card_outlined;

  @override
  List<Object> get props => [id, name];
}
