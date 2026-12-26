// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appName => 'مصروفي';

  @override
  String get languageToggle => 'EN';

  @override
  String get skip => 'تخطي';

  @override
  String get next => 'التالي';

  @override
  String get getStarted => 'ابدأ الآن';

  @override
  String get toggleThemeTooltip => 'تبديل المظهر';

  @override
  String get onboardingStep1Badge => 'قهوة • 85 ج.م';

  @override
  String get onboardingStep1Title => 'سجّل مصاريفك في ثوانٍ';

  @override
  String get onboardingStep1Subtitle =>
      'سجّل مصاريفك اليومية ودخلك المتغير بالجنيه مع اقتراحات ذكية بضغطة واحدة.';

  @override
  String get onboardingStep2Badge => 'ملخص شهري';

  @override
  String get onboardingStep2Title => 'افهم أنماط إنفاقك';

  @override
  String get onboardingStep2Subtitle =>
      'تابع رسوم بيانية واضحة، وأعلى الفئات إنفاقاً، وقارن دخلك بمصاريفك.';

  @override
  String get onboardingStep3Badge => 'أوفلاين وخاص 100%';

  @override
  String get onboardingStep3Title => 'التزم بخطتك كل يوم';

  @override
  String get onboardingStep3Subtitle =>
      'كل بياناتك محفوظة على جهازك فقط مع تذكير يومي اختياري الساعة 10 مساءً.';

  @override
  String get offlineReady => 'جاهز أوفلاين';

  @override
  String get splashTagline =>
      'تابع مصاريفك اليومية وأدر رصيدك بالجنيه\nوابقَ دائماً متحكماً في ميزانيتك.';

  @override
  String get loadingLocalVault => 'جاري تحميل بياناتك المحلية...';
}
