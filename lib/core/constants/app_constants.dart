/// Centralized spacing, radii, animation durations, and storage keys.
abstract final class AppConstants {
  // App metadata
  static const String appName = 'Masroofy';
  static const String appNameAr = 'مصروفي';
  static const String defaultCurrency = 'EGP';

  // Spacing system
  static const double spaceXs = 4;
  static const double spaceSm = 8;
  static const double spaceMd = 12;
  static const double spaceLg = 16;
  static const double spaceXl = 20;
  static const double space2xl = 24;
  static const double space3xl = 32;

  // Border radii
  static const double radiusSm = 8;
  static const double radiusMd = 12;
  static const double radiusLg = 16;
  static const double radiusXl = 24;
  static const double radiusFull = 9999;

  // SharedPreferences keys
  static const String keyThemeMode = 'masroofy_theme_mode';
  static const String keyLocale = 'masroofy_locale';
  static const String keyOnboardingDone = 'masroofy_onboarding_done';
  static const String keyCurrency = 'masroofy_currency';
  static const String keyReminderEnabled = 'masroofy_reminder_enabled';
  static const String keyReminderHour = 'masroofy_reminder_hour';
  static const String keyReminderMinute = 'masroofy_reminder_minute';

  // Animation durations
  static const Duration animFast = Duration(milliseconds: 180);
  static const Duration animNormal = Duration(milliseconds: 280);
  static const Duration animSlow = Duration(milliseconds: 450);
  static const Duration splashDuration = Duration(milliseconds: 1800);

  // Layout defaults
  static const double pagePadding = 16;
  static const double buttonHeight = 48;
  static const double inputHeight = 52;
}
