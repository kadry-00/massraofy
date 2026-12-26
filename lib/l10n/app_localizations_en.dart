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
  String get toggleThemeTooltip => 'Change app appearance';

  @override
  String get onboardingStep1Badge => 'Coffee • EGP 85';

  @override
  String get onboardingStep1Title => 'Track Your Money in Seconds';

  @override
  String get onboardingStep1Subtitle =>
      'Keep track of money in and money spent, with quick suggestions for your regular expenses.';

  @override
  String get onboardingStep2Badge => 'Monthly Overview';

  @override
  String get onboardingStep2Title => 'See Where Your Money Goes';

  @override
  String get onboardingStep2Subtitle =>
      'Check clear monthly charts, your top spending categories, and how money in compares with money spent.';

  @override
  String get onboardingStep3Badge => '100% Offline & Private';

  @override
  String get onboardingStep3Title => 'Stay on Track Every Day';

  @override
  String get onboardingStep3Subtitle =>
      'Your data stays on your device. Set an optional daily reminder for 10:00 PM.';

  @override
  String get offlineReady => 'Offline Ready';

  @override
  String get splashTagline =>
      'Keep up with your money and know\nwhere it goes.';

  @override
  String get loadingLocalVault => 'Getting your data ready...';

  @override
  String get goodMorning => 'Good morning';

  @override
  String get goodAfternoon => 'Good afternoon';

  @override
  String get goodEvening => 'Good evening';

  @override
  String get quickAdd => 'Quick Add';

  @override
  String get availableBalance => 'My Current Balance';

  @override
  String get offline => 'Offline';

  @override
  String get income => 'Money In';

  @override
  String get expenses => 'Money Spent';

  @override
  String get addExpense => 'Record Expense';

  @override
  String get addIncome => 'Add Money';

  @override
  String get quickRecordExpense => 'Record Expense';

  @override
  String get monthlySpendingProgress => 'Monthly Overview';

  @override
  String get monthlyBudget => 'Monthly budget';

  @override
  String spentOfBudget(String spent, String budget) {
    return 'Spent $spent of $budget';
  }

  @override
  String amountLeft(String amount) {
    return '$amount left';
  }

  @override
  String get recentTransactions => 'Recent Money Activity';

  @override
  String get seeAll => 'See all';

  @override
  String get noTransactionsYet => 'No money activity yet';

  @override
  String get noTransactionsSubtitle =>
      'Add money or record your first expense to get started.';

  @override
  String get navHome => 'Home';

  @override
  String get navHistory => 'Activity';

  @override
  String get navAnalytics => 'Insights';

  @override
  String get navSettings => 'Settings';

  @override
  String get currencyEgp => 'EGP';

  @override
  String get catFood => 'Food & Drink';

  @override
  String get catTransport => 'Transport';

  @override
  String get catBills => 'Bills';

  @override
  String get catHealth => 'Health';

  @override
  String get catShopping => 'Shopping';

  @override
  String get catRent => 'Rent';

  @override
  String get catEducation => 'Education';

  @override
  String get catEntertainment => 'Entertainment';

  @override
  String get catSubscriptions => 'Subscriptions';

  @override
  String get catPersonal => 'Personal';

  @override
  String get catOther => 'Other';

  @override
  String get incomeSourceSalary => 'Salary';

  @override
  String get incomeSourceExtraWork => 'Extra work';

  @override
  String get incomeSourceFreelance => 'Freelance work';

  @override
  String get incomeSourceGift => 'Gift';

  @override
  String get incomeSourceTransfer => 'Transfer';

  @override
  String get incomeSourceSale => 'Sale';

  @override
  String get incomeSourceOther => 'Other source';

  @override
  String get incomeFormTitle => 'Add Money';

  @override
  String get expenseFormTitle => 'Record Expense';

  @override
  String get incomeAmountQuestion => 'How much money did you get?';

  @override
  String get expenseAmountQuestion => 'How much did you spend?';

  @override
  String get incomeSourceQuestion => 'Where did this money come from?';

  @override
  String get expenseCategoryQuestion => 'What did you spend it on?';

  @override
  String get expenseDescriptionQuestion =>
      'What exactly did you spend your money on?';

  @override
  String get expenseDescriptionHint => 'Describe what you spent on...';

  @override
  String get expenseDescriptionRequired => 'Please describe what you spent on.';

  @override
  String get customCategoryQuestion => 'What type of expense is this?';

  @override
  String get customCategoryHint => 'Enter a new category name...';

  @override
  String get customCategoryNameRequired => 'Enter a category name first.';

  @override
  String get customCategoryMustBeAdded => 'Add this category before saving.';

  @override
  String get addCustomCategory => 'Add a new category';

  @override
  String get manageCustomCategories => 'Manage categories';

  @override
  String get customCategoryAlreadyExists => 'This category already exists.';

  @override
  String get customCategoryAdded => 'Category added successfully.';

  @override
  String get customCategoryRenamed => 'Category renamed successfully.';

  @override
  String get customCategoryDeleted => 'Category deleted.';

  @override
  String get customCategoryNotFound => 'This category is no longer available.';

  @override
  String get noCustomCategories =>
      'You haven\'t added any custom categories yet.';

  @override
  String get renameCategory => 'Rename category';

  @override
  String get deleteCustomCategoryTitle => 'Delete this category?';

  @override
  String get deleteCustomCategoryMessage =>
      'Are you sure you want to delete this category?';

  @override
  String get customIncomeSourceQuestion => 'What was the source of this money?';

  @override
  String get customIncomeSourceHint => 'Enter an income source...';

  @override
  String get customIncomeSourceRequired => 'Please enter an income source.';

  @override
  String get done => 'Done';

  @override
  String get save => 'Save';

  @override
  String get expense => 'Expense';

  @override
  String get frequentSuggestions => 'Frequent suggestions';

  @override
  String get viewAll => 'View all';

  @override
  String get date => 'Date';

  @override
  String get notesOptional => 'Notes (optional)';

  @override
  String get notesHint => 'Add a short note...';

  @override
  String get invalidAmount => 'Please enter a valid amount greater than 0';

  @override
  String get incomeSaved => 'Done! The money has been added to your balance.';

  @override
  String get expenseSaved => 'Done! Your expense has been recorded.';

  @override
  String get saveIncome => 'Add Money';

  @override
  String get saveExpense => 'Record Expense';

  @override
  String get historyTitle => 'All My Transactions';

  @override
  String get searchTransactionsHint => 'Search for something...';

  @override
  String get filterAll => 'All Activity';

  @override
  String get filterIncome => 'Money In';

  @override
  String get filterExpenses => 'Money Spent';

  @override
  String get deleteTransactionTitle => 'Delete this transaction?';

  @override
  String get deleteTransactionMessage =>
      'Are you sure you want to delete this transaction?';

  @override
  String get delete => 'Delete';

  @override
  String get edit => 'Edit';

  @override
  String get cancel => 'Cancel';

  @override
  String get transactionDeleted => 'Transaction deleted.';

  @override
  String get noMatchingTransactions => 'No matching transactions';

  @override
  String get noMatchingSubtitle =>
      'Try another search or choose a different filter.';

  @override
  String get analyticsTitle => 'Where Did My Money Go?';

  @override
  String get monthlySpending => 'Money Spent This Month';

  @override
  String get monthlyExpenseBreakdown => 'What Did I Spend My Money On?';

  @override
  String get total => 'Total';

  @override
  String get spendingTrend => 'Spending Trend';

  @override
  String monthlyComparisonLabel(String change) {
    return 'vs. last month: $change';
  }

  @override
  String get weekly => 'Weekly';

  @override
  String get monthly => 'Monthly';

  @override
  String get highestSpendingCategories => 'Your Top Spending Categories';

  @override
  String get smartSavingTip => 'A Tip to Help You Save';

  @override
  String get noAnalyticsYet =>
      'Add a few transactions to see your spending breakdown.';

  @override
  String get smartSuggestionsTitle => 'Suggestions for You';

  @override
  String get mostUsedCategories => 'Common Spending Categories';

  @override
  String get suggestedForRightNow => 'Try This Again';

  @override
  String get frequentlyPurchasedItems => 'Things You Spend on Often';

  @override
  String timesUsed(int count) {
    return '$count times';
  }

  @override
  String get usuallyLoggedAroundNow => 'You often spend money on this.';

  @override
  String get reusePreviousTransaction => 'Use This Transaction Again';

  @override
  String get noSuggestionsYet => 'No suggestions yet';

  @override
  String get noSuggestionsSubtitle =>
      'Add a few transactions and we\'ll start making suggestions.';

  @override
  String get settingsTitle => 'Settings';

  @override
  String get offlinePrivateTitle => 'Your data stays on this device';

  @override
  String get offlinePrivateSubtitle =>
      'Your financial data is stored here. No account needed.';

  @override
  String get preferences => 'Preferences';

  @override
  String get theme => 'Appearance';

  @override
  String get darkModeSubtitle => 'Switch between light and dark';

  @override
  String get language => 'App language';

  @override
  String get languageSubtitle => 'Choose Arabic or English';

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
  String get dailyReminder => 'Remind me to log my spending';

  @override
  String get dailyReminderSubtitle => 'A daily reminder on this device';

  @override
  String get backupAndRestore => 'Backup & Restore';

  @override
  String get backupDescription =>
      'Back up your financial data or restore a previous copy.';

  @override
  String get backup => 'Backup';

  @override
  String get restore => 'Restore';

  @override
  String get backupComingSoon => 'Backup and restore will be available later.';

  @override
  String get localAndroidNotification => 'Local Android notification';

  @override
  String get reminderTime => 'What time should I remind you?';

  @override
  String get notificationPreview => 'Notification Preview';

  @override
  String get reminderNotificationBody =>
      'Don\'t forget to log what you spent today!';

  @override
  String get openAddExpense => 'Open Add Expense';

  @override
  String weekOfMonth(int week) {
    return 'Week $week';
  }

  @override
  String get phaseFoundationReady => 'Phase 1 foundation is ready.';
}
