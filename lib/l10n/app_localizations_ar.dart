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

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء النور';

  @override
  String get quickAdd => 'إضافة سريعة';

  @override
  String get availableBalance => 'الرصيد المتاح';

  @override
  String get offline => 'أوفلاين';

  @override
  String get income => 'الدخل';

  @override
  String get expenses => 'المصاريف';

  @override
  String get addExpense => 'إضافة مصروف';

  @override
  String get addIncome => 'إضافة دخل';

  @override
  String get monthlySpendingProgress => 'تقدم الإنفاق الشهري';

  @override
  String spentOfBudget(String spent, String budget) {
    return '$spent من $budget';
  }

  @override
  String amountLeft(String amount) {
    return 'متبقي $amount';
  }

  @override
  String get recentTransactions => 'أحدث المعاملات';

  @override
  String get seeAll => 'عرض الكل';

  @override
  String get noTransactionsYet => 'لا توجد معاملات بعد';

  @override
  String get noTransactionsSubtitle =>
      'اضغط على إضافة مصروف أو دخل لبدء تتبع ميزانيتك.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navHistory => 'السجل';

  @override
  String get navAnalytics => 'التحليلات';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get currencyEgp => 'ج.م';

  @override
  String get catGroceries => 'بقالة';

  @override
  String get catFood => 'طعام';

  @override
  String get catTransport => 'مواصلات';

  @override
  String get catBills => 'فواتير';

  @override
  String get catHealth => 'صحة';

  @override
  String get catShopping => 'تسوق';

  @override
  String get catSalary => 'راتب';

  @override
  String get catFreelance => 'عمل حر';

  @override
  String get addTransactionTitle => 'إضافة معاملة';

  @override
  String get expense => 'مصروف';

  @override
  String amountWithCurrency(String currency) {
    return 'المبلغ ($currency)';
  }

  @override
  String get frequentSuggestions => 'اقتراحات متكررة';

  @override
  String get viewAll => 'عرض الكل';

  @override
  String get category => 'الفئة';

  @override
  String get itemName => 'اسم البند';

  @override
  String get itemNameHint => 'مثال: قهوة سيلانترو';

  @override
  String get date => 'التاريخ';

  @override
  String get time => 'الوقت';

  @override
  String get notesOptional => 'ملاحظات (اختياري)';

  @override
  String get notesHint => 'أضف ملاحظة قصيرة...';

  @override
  String get saveTransaction => 'حفظ المعاملة';

  @override
  String get invalidAmount => 'يرجى إدخال مبلغ صحيح أكبر من صفر';

  @override
  String get itemNameRequired => 'يرجى إدخال اسم البند';

  @override
  String get transactionSaved => 'تمت إضافة المعاملة بنجاح';

  @override
  String get historyTitle => 'السجل';

  @override
  String get searchTransactionsHint => 'ابحث عن قهوة، أوبر، راتب...';

  @override
  String get filterAll => 'الكل';

  @override
  String get deleteTransactionTitle => 'حذف المعاملة';

  @override
  String get deleteTransactionMessage =>
      'هل أنت متأكد من حذف هذه المعاملة؟ لا يمكن التراجع عن ذلك.';

  @override
  String get delete => 'حذف';

  @override
  String get cancel => 'إلغاء';

  @override
  String get transactionDeleted => 'تم حذف المعاملة بنجاح';

  @override
  String get noMatchingTransactions => 'لا توجد نتائج مطابقة';

  @override
  String get noMatchingSubtitle => 'جرّب كلمة بحث أخرى أو امسح الفلتر النشط.';

  @override
  String get analyticsTitle => 'التحليلات';

  @override
  String get monthlySpending => 'الإنفاق الشهري';

  @override
  String get monthlyExpenseBreakdown => 'توزيع المصاريف الشهرية';

  @override
  String get total => 'الإجمالي';

  @override
  String get spendingTrend => 'اتجاه الإنفاق';

  @override
  String get weekly => 'أسبوعي';

  @override
  String get monthly => 'شهري';

  @override
  String get highestSpendingCategories => 'أعلى الفئات إنفاقاً';

  @override
  String get smartSavingTip => 'نصيحة ذكية للتوفير';

  @override
  String get noAnalyticsYet =>
      'أضف معاملات لعرض رسومك البيانية ونصائح التوفير.';

  @override
  String get smartSuggestionsTitle => 'اقتراحات ذكية';

  @override
  String get mostUsedCategories => 'أكثر الفئات استخداماً';

  @override
  String get suggestedForRightNow => 'مقترح لك الآن';

  @override
  String get frequentlyPurchasedItems => 'البنود المتكررة';

  @override
  String timesUsed(int count) {
    return '$count مرات';
  }

  @override
  String get usuallyLoggedAroundNow => 'تسجّله عادةً في هذا الوقت';

  @override
  String get noSuggestionsYet => 'لا توجد اقتراحات بعد';

  @override
  String get noSuggestionsSubtitle =>
      'سجّل بعض المصاريف وسيتعلم مصروفي بنودك المتكررة محلياً.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get offlinePrivateTitle => 'أوفلاين وخاص 100%';

  @override
  String get offlinePrivateSubtitle =>
      'كل بياناتك المالية محفوظة محلياً على جهازك فقط. لا يلزم حساب.';

  @override
  String get preferences => 'التفضيلات';

  @override
  String get darkMode => 'الوضع الداكن';

  @override
  String get darkModeSubtitle => 'التبديل بين الوضع الفاتح والداكن';

  @override
  String get language => 'اللغة';

  @override
  String get languageSubtitle => 'الإنجليزية (LTR) / العربية (RTL)';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get currency => 'العملة';

  @override
  String get currencySubtitle => 'الجنيه المصري (الافتراضي)';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get dailyReminder => 'التذكير اليومي';

  @override
  String get dailyReminderSubtitle => 'مفعّل • يومياً الساعة 10:00 مساءً';

  @override
  String get backupAndRestore => 'النسخ الاحتياطي والاستعادة';

  @override
  String get backupDescription =>
      'صدّر نسخة احتياطية محلية إلى هاتفك أو استعد من نسخة سابقة.';

  @override
  String get backup => 'نسخ احتياطي';

  @override
  String get restore => 'استعادة';

  @override
  String get backupComingSoon =>
      'سيتم ربط النسخ الاحتياطي المحلي في مرحلة قاعدة البيانات.';

  @override
  String get localAndroidNotification => 'إشعار محلي على أندرويد';

  @override
  String get reminderTime => 'وقت التذكير';

  @override
  String get notificationPreview => 'معاينة الإشعار';

  @override
  String get reminderNotificationBody => 'متنساش تسجل مصاريفك النهارده!';

  @override
  String get openAddExpense => 'فتح إضافة مصروف';
}
