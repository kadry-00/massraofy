import 'package:flutter/material.dart';

import 'transaction_classification.dart';

enum IncomeSourceType implements IncomeClassification {
  salary('salary', Icons.payments_outlined),
  extraWork('extraWork', Icons.work_outline_rounded),
  freelance('freelance', Icons.laptop_mac_outlined),
  gift('gift', Icons.card_giftcard_rounded),
  transfer('transfer', Icons.swap_horiz_rounded),
  sale('sale', Icons.sell_outlined),
  other('other', Icons.more_horiz_rounded);

  const IncomeSourceType(this.id, this.icon);

  @override
  final String id;

  @override
  final IconData icon;

  @override
  String get name => id;
}
