// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'Masroofy';

  @override
  String get languageToggle => 'عربي';

  @override
  String get skip => 'Skip';

  @override
  String get next => 'Next';

  @override
  String get getStarted => 'Get Started';

  @override
  String get toggleThemeTooltip => 'Toggle theme';

  @override
  String get onboardingStep1Badge => 'Coffee • EGP 85';

  @override
  String get onboardingStep1Title => 'Log Expenses in Seconds';

  @override
  String get onboardingStep1Subtitle =>
      'Record daily spending and variable income in EGP with one-tap smart suggestions.';

  @override
  String get onboardingStep2Badge => 'Monthly Overview';

  @override
  String get onboardingStep2Title => 'Understand Your Spending';

  @override
  String get onboardingStep2Subtitle =>
      'See clear monthly charts, top categories, and compare income against expenses.';

  @override
  String get onboardingStep3Badge => '100% Offline & Private';

  @override
  String get onboardingStep3Title => 'Stay on Track Every Day';

  @override
  String get onboardingStep3Subtitle =>
      'All your data stays on your device with optional daily reminders at 10:00 PM.';

  @override
  String get offlineReady => 'Offline Ready';

  @override
  String get splashTagline =>
      'Track daily expenses, manage EGP balance,\nand stay in control.';

  @override
  String get loadingLocalVault => 'Loading local vault...';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get quickAdd => 'Quick Add';

  @override
  String get availableBalance => 'Available Balance';

  @override
  String get offline => 'Offline';

  @override
  String get income => 'Income';

  @override
  String get expenses => 'Expenses';

  @override
  String get addExpense => 'Add Expense';

  @override
  String get addIncome => 'Add Income';

  @override
  String get monthlySpendingProgress => 'Monthly Spending Progress';

  @override
  String spentOfBudget(String spent, String budget) {
    return '$spent of $budget';
  }

  @override
  String amountLeft(String amount) {
    return '$amount left';
  }

  @override
  String get recentTransactions => 'Recent Transactions';

  @override
  String get seeAll => 'See all';

  @override
  String get noTransactionsYet => 'No transactions yet';

  @override
  String get noTransactionsSubtitle =>
      'Tap Add Expense or Add Income to start tracking your budget.';

  @override
  String get navHome => 'Home';

  @override
  String get navHistory => 'History';

  @override
  String get navAnalytics => 'Analytics';

  @override
  String get navSettings => 'Settings';

  @override
  String get currencyEgp => 'EGP';

  @override
  String get catGroceries => 'Groceries';

  @override
  String get catFood => 'Food';

  @override
  String get catTransport => 'Transport';
}
