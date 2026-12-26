import 'package:intl/intl.dart';

/// Formats monetary amounts consistently across the app.
abstract final class CurrencyFormatter {
  static String format(
    double amount, {
    String currencySymbol = 'EGP',
    bool showDecimals = false,
  }) {
    final pattern = showDecimals ? '#,##0.00' : '#,##0';
    final formatted = NumberFormat(pattern).format(amount.abs());
    return '$currencySymbol $formatted';
  }

  static String formatSigned(
    double amount, {
    required bool isIncome,
    String currencySymbol = 'EGP',
  }) {
    final sign = isIncome ? '+' : '-';
    return '$sign${format(amount, currencySymbol: currencySymbol)}';
  }
}
