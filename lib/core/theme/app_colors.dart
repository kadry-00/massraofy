import 'package:flutter/material.dart';

/// Centralized color palette extracted directly from the Masroofy Figma file.
///
/// Screens and widgets must reference these tokens or `Theme.of(context)`
/// instead of hardcoding hex values.
abstract final class AppColors {
  // Brand & Accent
  static const Color primary = Color(0xFF006B58);
  static const Color primaryLight = Color(0xFF16A085);
  static const Color secondaryMutedLight = Color(0xFF9EDBD0);
  static const Color primaryDark = Color(0xFF45BEA2);
  static const Color primaryContainerLight = Color(0xFF82F7D8);
  static const Color primaryContainerDark = Color(0xFF005142);
  static const Color onPrimaryContainerLight = Color(0xFF002019);
  static const Color onPrimaryContainerDark = Color(0xFFB8FFE9);

  // Light Surfaces & Borders
  static const Color lightBackground = Color(0xFFF5F7FA);
  static const Color lightSurface = Color(0xFFFFFFFF);
  static const Color lightSurfaceVariant = Color(0xFFEFF3F8);
  static const Color lightBorder = Color(0xFFDBE3EF);
  static const Color lightTextPrimary = Color(0xFF141C24);
  static const Color lightTextSecondary = Color(0xFF575F69);

  // Dark Surfaces & Borders
  static const Color darkBackground = Color(0xFF101820);
  static const Color darkSurface = Color(0xFF1B2733);
  static const Color darkSurfaceVariant = Color(0xFF29313A);
  static const Color darkBorder = Color(0xFF29313A);
  static const Color darkTextPrimary = Color(0xFFE9F1FD);
  static const Color darkTextSecondary = Color(0xFFA4ACB7);

  // Semantic: Income / Success
  static const Color incomeLight = Color(0xFF006D37);
  static const Color incomeContainerLight = Color(0xFFC3FFCD);
  static const Color onIncomeContainerLight = Color(0xFF00210C);
  static const Color incomeDark = Color(0xFF4AE183);
  static const Color incomeContainerDark = Color(0xFF005228);

  // Semantic: Expense / Error
  static const Color expenseLight = Color(0xFFB4271D);
  static const Color expenseContainerLight = Color(0xFFFFEDEA);
  static const Color onExpenseContainerLight = Color(0xFF410000);
  static const Color expenseDark = Color(0xFFFF8A7A);
  static const Color expenseContainerDark = Color(0xFF690001);
  static const Color onExpenseContainerDark = Color(0xFFFFDAD5);

  // Semantic: Warning / Highlight
  static const Color warningContainerLight = Color(0xFFFFEEDE);
  static const Color onWarningContainerLight = Color(0xFF2B1700);
  static const Color warningContainerDark = Color(0xFF472A00);
  static const Color onWarningContainerDark = Color(0xFFFFDDB9);

  // Neutrals
  static const Color white = Color(0xFFFFFFFF);
  static const Color transparent = Colors.transparent;
}
