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
}
