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

  @override
  String get catBills => 'Bills';

  @override
  String get catHealth => 'Health';

  @override
  String get catShopping => 'Shopping';

  @override
  String get catSalary => 'Salary';

  @override
  String get catFreelance => 'Freelance';

  @override
  String get addTransactionTitle => 'Add Transaction';

  @override
  String get expense => 'Expense';

  @override
  String amountWithCurrency(String currency) {
    return 'Amount ($currency)';
  }

  @override
  String get frequentSuggestions => 'Frequent suggestions';

  @override
  String get viewAll => 'View all';

  @override
  String get category => 'Category';

  @override
  String get itemName => 'Item name';

  @override
  String get itemNameHint => 'e.g. Cilantro Coffee';

  @override
  String get date => 'Date';

  @override
  String get time => 'Time';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get notesHint => 'Add a short note...';

  @override
  String get saveTransaction => 'Save Transaction';

  @override
  String get invalidAmount => 'Please enter a valid amount greater than 0';

  @override
  String get itemNameRequired => 'Please enter an item name';

  @override
  String get transactionSaved => 'Transaction added successfully';

  @override
  String get historyTitle => 'History';

  @override
  String get searchTransactionsHint => 'Search coffee, Uber, salary...';

  @override
  String get filterAll => 'All';

  @override
  String get deleteTransactionTitle => 'Delete Transaction';

  @override
  String get deleteTransactionMessage =>
      'Are you sure you want to delete this transaction? This cannot be undone.';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get transactionDeleted => 'Transaction deleted successfully';

  @override
  String get noMatchingTransactions => 'No matching transactions';

  @override
  String get noMatchingSubtitle =>
      'Try a different search term or clear the active filter.';

  @override
  String get analyticsTitle => 'Analytics';

  @override
  String get monthlySpending => 'Monthly Spending';

  @override
  String get monthlyExpenseBreakdown => 'Monthly Expense Breakdown';

  @override
  String get total => 'Total';

  @override
  String get spendingTrend => 'Spending Trend';

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get highestSpendingCategories => 'Highest Spending Categories';

  @override
  String get smartSavingTip => 'Smart Saving Tip';

  @override
  String get noAnalyticsYet =>
      'Add transactions to unlock your spending charts and saving tips.';

  @override
  String get smartSuggestionsTitle => 'Smart Suggestions';

  @override
  String get mostUsedCategories => 'Most Used Categories';

  @override
  String get suggestedForRightNow => 'Suggested for Right Now';

  @override
  String get frequentlyPurchasedItems => 'Frequently Purchased Items';

  @override
  String timesUsed(int count) {
    return '$count times';
  }

  @override
  String get usuallyLoggedAroundNow => 'Usually logged around this time';

  @override
  String get noSuggestionsYet => 'No suggestions yet';

  @override
  String get noSuggestionsSubtitle =>
      'Record a few expenses and Masroofy will learn your frequent items locally.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get offlinePrivateTitle => '100% Offline & Private';

  @override
  String get offlinePrivateSubtitle =>
      'All financial data is stored locally on this device. No account required.';

  @override
  String get preferences => 'Preferences';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get darkModeSubtitle => 'Switch between Light and Dark theme';

  @override
  String get language => 'Language';

  @override
  String get languageSubtitle => 'English (LTR) / Arabic (RTL)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get currency => 'Currency';

  @override
  String get currencySubtitle => 'Egyptian Pound (Default)';

  @override
  String get notifications => 'Notifications';

  @override
  String get dailyReminder => 'Daily Reminder';

  @override
  String get dailyReminderSubtitle => 'Active • Every day at 10:00 PM';

  @override
  String get backupAndRestore => 'Backup & Restore';

  @override
  String get backupDescription =>
      'Export a local backup file to your phone storage or restore from an existing backup.';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restore';

  @override
  String get backupComingSoon =>
      'Local JSON backup will be connected in the database phase.';

  @override
  String get localAndroidNotification => 'Local Android notification';

  @override
  String get reminderTime => 'Reminder Time';

  @override
  String get notificationPreview => 'Notification Preview';

  @override
  String get reminderNotificationBody =>
      'Don\'t forget to record your expenses today!';

  @override
  String get openAddExpense => 'Open Add Expense';
}
