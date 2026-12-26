import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Masroofy'**
  String get appName;

  /// No description provided for @languageToggle.
  ///
  /// In en, this message translates to:
  /// **'عربي'**
  String get languageToggle;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @getStarted.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get getStarted;

  /// No description provided for @toggleThemeTooltip.
  ///
  /// In en, this message translates to:
  /// **'Change app appearance'**
  String get toggleThemeTooltip;

  /// No description provided for @onboardingStep1Badge.
  ///
  /// In en, this message translates to:
  /// **'Coffee • EGP 85'**
  String get onboardingStep1Badge;

  /// No description provided for @onboardingStep1Title.
  ///
  /// In en, this message translates to:
  /// **'Track Your Money in Seconds'**
  String get onboardingStep1Title;

  /// No description provided for @onboardingStep1Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Keep track of money in and money spent, with quick suggestions for your regular expenses.'**
  String get onboardingStep1Subtitle;

  /// No description provided for @onboardingStep2Badge.
  ///
  /// In en, this message translates to:
  /// **'Monthly Overview'**
  String get onboardingStep2Badge;

  /// No description provided for @onboardingStep2Title.
  ///
  /// In en, this message translates to:
  /// **'See Where Your Money Goes'**
  String get onboardingStep2Title;

  /// No description provided for @onboardingStep2Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Check clear monthly charts, your top spending categories, and how money in compares with money spent.'**
  String get onboardingStep2Subtitle;

  /// No description provided for @onboardingStep3Badge.
  ///
  /// In en, this message translates to:
  /// **'100% Offline & Private'**
  String get onboardingStep3Badge;

  /// No description provided for @onboardingStep3Title.
  ///
  /// In en, this message translates to:
  /// **'Stay on Track Every Day'**
  String get onboardingStep3Title;

  /// No description provided for @onboardingStep3Subtitle.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on your device. Set an optional daily reminder for 10:00 PM.'**
  String get onboardingStep3Subtitle;

  /// No description provided for @offlineReady.
  ///
  /// In en, this message translates to:
  /// **'Offline Ready'**
  String get offlineReady;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Keep up with your money and know\nwhere it goes.'**
  String get splashTagline;

  /// No description provided for @loadingLocalVault.
  ///
  /// In en, this message translates to:
  /// **'Getting your data ready...'**
  String get loadingLocalVault;

  /// No description provided for @goodMorning.
  ///
  /// In en, this message translates to:
  /// **'Good morning'**
  String get goodMorning;

  /// No description provided for @goodAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Good afternoon'**
  String get goodAfternoon;

  /// No description provided for @goodEvening.
  ///
  /// In en, this message translates to:
  /// **'Good evening'**
  String get goodEvening;

  /// No description provided for @quickAdd.
  ///
  /// In en, this message translates to:
  /// **'Quick Add'**
  String get quickAdd;

  /// No description provided for @availableBalance.
  ///
  /// In en, this message translates to:
  /// **'My Current Balance'**
  String get availableBalance;

  /// No description provided for @offline.
  ///
  /// In en, this message translates to:
  /// **'Offline'**
  String get offline;

  /// No description provided for @income.
  ///
  /// In en, this message translates to:
  /// **'Money In'**
  String get income;

  /// No description provided for @expenses.
  ///
  /// In en, this message translates to:
  /// **'Money Spent'**
  String get expenses;

  /// No description provided for @addExpense.
  ///
  /// In en, this message translates to:
  /// **'Record Expense'**
  String get addExpense;

  /// No description provided for @addIncome.
  ///
  /// In en, this message translates to:
  /// **'Add Money'**
  String get addIncome;

  /// No description provided for @quickRecordExpense.
  ///
  /// In en, this message translates to:
  /// **'Record Expense'**
  String get quickRecordExpense;

  /// No description provided for @monthlySpendingProgress.
  ///
  /// In en, this message translates to:
  /// **'Monthly Overview'**
  String get monthlySpendingProgress;

  /// No description provided for @monthlyBudget.
  ///
  /// In en, this message translates to:
  /// **'Monthly budget'**
  String get monthlyBudget;

  /// No description provided for @spentOfBudget.
  ///
  /// In en, this message translates to:
  /// **'Spent {spent} of {budget}'**
  String spentOfBudget(String spent, String budget);

  /// No description provided for @amountLeft.
  ///
  /// In en, this message translates to:
  /// **'{amount} left'**
  String amountLeft(String amount);

  /// No description provided for @recentTransactions.
  ///
  /// In en, this message translates to:
  /// **'Recent Money Activity'**
  String get recentTransactions;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @noTransactionsYet.
  ///
  /// In en, this message translates to:
  /// **'No money activity yet'**
  String get noTransactionsYet;

  /// No description provided for @noTransactionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add money or record your first expense to get started.'**
  String get noTransactionsSubtitle;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navHistory.
  ///
  /// In en, this message translates to:
  /// **'Activity'**
  String get navHistory;

  /// No description provided for @navAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Insights'**
  String get navAnalytics;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @currencyEgp.
  ///
  /// In en, this message translates to:
  /// **'EGP'**
  String get currencyEgp;

  /// No description provided for @catFood.
  ///
  /// In en, this message translates to:
  /// **'Food & Drink'**
  String get catFood;

  /// No description provided for @catTransport.
  ///
  /// In en, this message translates to:
  /// **'Transport'**
  String get catTransport;

  /// No description provided for @catBills.
  ///
  /// In en, this message translates to:
  /// **'Bills'**
  String get catBills;

  /// No description provided for @catHealth.
  ///
  /// In en, this message translates to:
  /// **'Health'**
  String get catHealth;

  /// No description provided for @catShopping.
  ///
  /// In en, this message translates to:
  /// **'Shopping'**
  String get catShopping;

  /// No description provided for @catRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get catRent;

  /// No description provided for @catEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get catEducation;

  /// No description provided for @catEntertainment.
  ///
  /// In en, this message translates to:
  /// **'Entertainment'**
  String get catEntertainment;

  /// No description provided for @catSubscriptions.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get catSubscriptions;

  /// No description provided for @catPersonal.
  ///
  /// In en, this message translates to:
  /// **'Personal'**
  String get catPersonal;

  /// No description provided for @catOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get catOther;

  /// No description provided for @incomeSourceSalary.
  ///
  /// In en, this message translates to:
  /// **'Salary'**
  String get incomeSourceSalary;

  /// No description provided for @incomeSourceExtraWork.
  ///
  /// In en, this message translates to:
  /// **'Extra work'**
  String get incomeSourceExtraWork;

  /// No description provided for @incomeSourceFreelance.
  ///
  /// In en, this message translates to:
  /// **'Freelance work'**
  String get incomeSourceFreelance;

  /// No description provided for @incomeSourceGift.
  ///
  /// In en, this message translates to:
  /// **'Gift'**
  String get incomeSourceGift;

  /// No description provided for @incomeSourceTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get incomeSourceTransfer;

  /// No description provided for @incomeSourceSale.
  ///
  /// In en, this message translates to:
  /// **'Sale'**
  String get incomeSourceSale;

  /// No description provided for @incomeSourceOther.
  ///
  /// In en, this message translates to:
  /// **'Other source'**
  String get incomeSourceOther;

  /// No description provided for @incomeFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Money'**
  String get incomeFormTitle;

  /// No description provided for @expenseFormTitle.
  ///
  /// In en, this message translates to:
  /// **'Record Expense'**
  String get expenseFormTitle;

  /// No description provided for @incomeAmountQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much money did you get?'**
  String get incomeAmountQuestion;

  /// No description provided for @expenseAmountQuestion.
  ///
  /// In en, this message translates to:
  /// **'How much did you spend?'**
  String get expenseAmountQuestion;

  /// No description provided for @incomeSourceQuestion.
  ///
  /// In en, this message translates to:
  /// **'Where did this money come from?'**
  String get incomeSourceQuestion;

  /// No description provided for @expenseCategoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'What did you spend it on?'**
  String get expenseCategoryQuestion;

  /// No description provided for @expenseDescriptionQuestion.
  ///
  /// In en, this message translates to:
  /// **'What exactly did you spend your money on?'**
  String get expenseDescriptionQuestion;

  /// No description provided for @expenseDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Describe what you spent on...'**
  String get expenseDescriptionHint;

  /// No description provided for @expenseDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Please describe what you spent on.'**
  String get expenseDescriptionRequired;

  /// No description provided for @customCategoryQuestion.
  ///
  /// In en, this message translates to:
  /// **'What type of expense is this?'**
  String get customCategoryQuestion;

  /// No description provided for @customCategoryHint.
  ///
  /// In en, this message translates to:
  /// **'Enter a new category name...'**
  String get customCategoryHint;

  /// No description provided for @customCategoryNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a category name first.'**
  String get customCategoryNameRequired;

  /// No description provided for @customCategoryMustBeAdded.
  ///
  /// In en, this message translates to:
  /// **'Add this category before saving.'**
  String get customCategoryMustBeAdded;

  /// No description provided for @addCustomCategory.
  ///
  /// In en, this message translates to:
  /// **'Add a new category'**
  String get addCustomCategory;

  /// No description provided for @manageCustomCategories.
  ///
  /// In en, this message translates to:
  /// **'Manage categories'**
  String get manageCustomCategories;

  /// No description provided for @customCategoryAlreadyExists.
  ///
  /// In en, this message translates to:
  /// **'This category already exists.'**
  String get customCategoryAlreadyExists;

  /// No description provided for @customCategoryAdded.
  ///
  /// In en, this message translates to:
  /// **'Category added successfully.'**
  String get customCategoryAdded;

  /// No description provided for @customCategoryRenamed.
  ///
  /// In en, this message translates to:
  /// **'Category renamed successfully.'**
  String get customCategoryRenamed;

  /// No description provided for @customCategoryDeleted.
  ///
  /// In en, this message translates to:
  /// **'Category deleted.'**
  String get customCategoryDeleted;

  /// No description provided for @customCategoryNotFound.
  ///
  /// In en, this message translates to:
  /// **'This category is no longer available.'**
  String get customCategoryNotFound;

  /// No description provided for @noCustomCategories.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t added any custom categories yet.'**
  String get noCustomCategories;

  /// No description provided for @renameCategory.
  ///
  /// In en, this message translates to:
  /// **'Rename category'**
  String get renameCategory;

  /// No description provided for @deleteCustomCategoryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this category?'**
  String get deleteCustomCategoryTitle;

  /// No description provided for @deleteCustomCategoryMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this category?'**
  String get deleteCustomCategoryMessage;

  /// No description provided for @customIncomeSourceQuestion.
  ///
  /// In en, this message translates to:
  /// **'What was the source of this money?'**
  String get customIncomeSourceQuestion;

  /// No description provided for @customIncomeSourceHint.
  ///
  /// In en, this message translates to:
  /// **'Enter an income source...'**
  String get customIncomeSourceHint;

  /// No description provided for @customIncomeSourceRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter an income source.'**
  String get customIncomeSourceRequired;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @expense.
  ///
  /// In en, this message translates to:
  /// **'Expense'**
  String get expense;

  /// No description provided for @frequentSuggestions.
  ///
  /// In en, this message translates to:
  /// **'Frequent suggestions'**
  String get frequentSuggestions;

  /// No description provided for @viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get viewAll;

  /// No description provided for @date.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get date;

  /// No description provided for @notesOptional.
  ///
  /// In en, this message translates to:
  /// **'Notes (optional)'**
  String get notesOptional;

  /// No description provided for @notesHint.
  ///
  /// In en, this message translates to:
  /// **'Add a short note...'**
  String get notesHint;

  /// No description provided for @invalidAmount.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid amount greater than 0'**
  String get invalidAmount;

  /// No description provided for @incomeSaved.
  ///
  /// In en, this message translates to:
  /// **'Done! The money has been added to your balance.'**
  String get incomeSaved;

  /// No description provided for @expenseSaved.
  ///
  /// In en, this message translates to:
  /// **'Done! Your expense has been recorded.'**
  String get expenseSaved;

  /// No description provided for @saveIncome.
  ///
  /// In en, this message translates to:
  /// **'Add Money'**
  String get saveIncome;

  /// No description provided for @saveExpense.
  ///
  /// In en, this message translates to:
  /// **'Record Expense'**
  String get saveExpense;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'All My Transactions'**
  String get historyTitle;

  /// No description provided for @searchTransactionsHint.
  ///
  /// In en, this message translates to:
  /// **'Search for something...'**
  String get searchTransactionsHint;

  /// No description provided for @filterAll.
  ///
  /// In en, this message translates to:
  /// **'All Activity'**
  String get filterAll;

  /// No description provided for @filterIncome.
  ///
  /// In en, this message translates to:
  /// **'Money In'**
  String get filterIncome;

  /// No description provided for @filterExpenses.
  ///
  /// In en, this message translates to:
  /// **'Money Spent'**
  String get filterExpenses;

  /// No description provided for @deleteTransactionTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this transaction?'**
  String get deleteTransactionTitle;

  /// No description provided for @deleteTransactionMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete this transaction?'**
  String get deleteTransactionMessage;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @transactionDeleted.
  ///
  /// In en, this message translates to:
  /// **'Transaction deleted.'**
  String get transactionDeleted;

  /// No description provided for @noMatchingTransactions.
  ///
  /// In en, this message translates to:
  /// **'No matching transactions'**
  String get noMatchingTransactions;

  /// No description provided for @noMatchingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Try another search or choose a different filter.'**
  String get noMatchingSubtitle;

  /// No description provided for @analyticsTitle.
  ///
  /// In en, this message translates to:
  /// **'Where Did My Money Go?'**
  String get analyticsTitle;

  /// No description provided for @monthlySpending.
  ///
  /// In en, this message translates to:
  /// **'Money Spent This Month'**
  String get monthlySpending;

  /// No description provided for @monthlyExpenseBreakdown.
  ///
  /// In en, this message translates to:
  /// **'What Did I Spend My Money On?'**
  String get monthlyExpenseBreakdown;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @spendingTrend.
  ///
  /// In en, this message translates to:
  /// **'Spending Trend'**
  String get spendingTrend;

  /// No description provided for @monthlyComparisonLabel.
  ///
  /// In en, this message translates to:
  /// **'vs. last month: {change}'**
  String monthlyComparisonLabel(String change);

  /// No description provided for @weekly.
  ///
  /// In en, this message translates to:
  /// **'Weekly'**
  String get weekly;

  /// No description provided for @monthly.
  ///
  /// In en, this message translates to:
  /// **'Monthly'**
  String get monthly;

  /// No description provided for @highestSpendingCategories.
  ///
  /// In en, this message translates to:
  /// **'Your Top Spending Categories'**
  String get highestSpendingCategories;

  /// No description provided for @smartSavingTip.
  ///
  /// In en, this message translates to:
  /// **'A Tip to Help You Save'**
  String get smartSavingTip;

  /// No description provided for @noAnalyticsYet.
  ///
  /// In en, this message translates to:
  /// **'Add a few transactions to see your spending breakdown.'**
  String get noAnalyticsYet;

  /// No description provided for @smartSuggestionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Suggestions for You'**
  String get smartSuggestionsTitle;

  /// No description provided for @mostUsedCategories.
  ///
  /// In en, this message translates to:
  /// **'Common Spending Categories'**
  String get mostUsedCategories;

  /// No description provided for @suggestedForRightNow.
  ///
  /// In en, this message translates to:
  /// **'Try This Again'**
  String get suggestedForRightNow;

  /// No description provided for @frequentlyPurchasedItems.
  ///
  /// In en, this message translates to:
  /// **'Things You Spend on Often'**
  String get frequentlyPurchasedItems;

  /// No description provided for @timesUsed.
  ///
  /// In en, this message translates to:
  /// **'{count} times'**
  String timesUsed(int count);

  /// No description provided for @usuallyLoggedAroundNow.
  ///
  /// In en, this message translates to:
  /// **'You often spend money on this.'**
  String get usuallyLoggedAroundNow;

  /// No description provided for @reusePreviousTransaction.
  ///
  /// In en, this message translates to:
  /// **'Use This Transaction Again'**
  String get reusePreviousTransaction;

  /// No description provided for @noSuggestionsYet.
  ///
  /// In en, this message translates to:
  /// **'No suggestions yet'**
  String get noSuggestionsYet;

  /// No description provided for @noSuggestionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a few transactions and we\'ll start making suggestions.'**
  String get noSuggestionsSubtitle;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @offlinePrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Your data stays on this device'**
  String get offlinePrivateTitle;

  /// No description provided for @offlinePrivateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your financial data is stored here. No account needed.'**
  String get offlinePrivateSubtitle;

  /// No description provided for @preferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get preferences;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get theme;

  /// No description provided for @darkModeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Switch between light and dark'**
  String get darkModeSubtitle;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get language;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Arabic or English'**
  String get languageSubtitle;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageArabic.
  ///
  /// In en, this message translates to:
  /// **'العربية'**
  String get languageArabic;

  /// No description provided for @currency.
  ///
  /// In en, this message translates to:
  /// **'Currency'**
  String get currency;

  /// No description provided for @currencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Egyptian Pound (Default)'**
  String get currencySubtitle;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @dailyReminder.
  ///
  /// In en, this message translates to:
  /// **'Remind me to log my spending'**
  String get dailyReminder;

  /// No description provided for @dailyReminderSubtitle.
  ///
  /// In en, this message translates to:
  /// **'A daily reminder on this device'**
  String get dailyReminderSubtitle;

  /// No description provided for @backupAndRestore.
  ///
  /// In en, this message translates to:
  /// **'Backup & Restore'**
  String get backupAndRestore;

  /// No description provided for @backupDescription.
  ///
  /// In en, this message translates to:
  /// **'Back up your financial data or restore a previous copy.'**
  String get backupDescription;

  /// No description provided for @backup.
  ///
  /// In en, this message translates to:
  /// **'Backup'**
  String get backup;

  /// No description provided for @restore.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restore;

  /// No description provided for @backupComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Backup and restore will be available later.'**
  String get backupComingSoon;

  /// No description provided for @localAndroidNotification.
  ///
  /// In en, this message translates to:
  /// **'Local Android notification'**
  String get localAndroidNotification;

  /// No description provided for @reminderTime.
  ///
  /// In en, this message translates to:
  /// **'What time should I remind you?'**
  String get reminderTime;

  /// No description provided for @notificationPreview.
  ///
  /// In en, this message translates to:
  /// **'Notification Preview'**
  String get notificationPreview;

  /// No description provided for @reminderNotificationBody.
  ///
  /// In en, this message translates to:
  /// **'Don\'t forget to log what you spent today!'**
  String get reminderNotificationBody;

  /// No description provided for @openAddExpense.
  ///
  /// In en, this message translates to:
  /// **'Open Add Expense'**
  String get openAddExpense;

  /// No description provided for @weekOfMonth.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String weekOfMonth(int week);

  /// No description provided for @phaseFoundationReady.
  ///
  /// In en, this message translates to:
  /// **'Phase 1 foundation is ready.'**
  String get phaseFoundationReady;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
