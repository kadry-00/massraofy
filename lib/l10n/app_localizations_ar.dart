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
  String get toggleThemeTooltip => 'غيّر شكل التطبيق';

  @override
  String get onboardingStep1Badge => 'قهوة • 85 ج.م';

  @override
  String get onboardingStep1Title => 'تابع فلوسك في ثواني';

  @override
  String get onboardingStep1Subtitle =>
      'سجّل الفلوس اللي دخلتلك واللي صرفتها، واستخدم اقتراحاتك المعتادة بضغطة واحدة.';

  @override
  String get onboardingStep2Badge => 'ملخص شهري';

  @override
  String get onboardingStep2Title => 'اعرف فلوسك بتروح فين';

  @override
  String get onboardingStep2Subtitle =>
      'شوف ملخصات ورسوم واضحة، واعرف أكتر حاجات صرفت عليها والفرق بين اللي دخللك واللي صرفته.';

  @override
  String get onboardingStep3Badge => 'أوفلاين وخاص 100%';

  @override
  String get onboardingStep3Title => 'التزم بخطتك كل يوم';

  @override
  String get onboardingStep3Subtitle =>
      'بياناتك بتفضل على جهازك، وممكن نِفكّرك كل يوم الساعة 10 بالليل.';

  @override
  String get offlineReady => 'جاهز أوفلاين';

  @override
  String get splashTagline => 'تابع فلوسك يوم بيوم\nواعرف بتروح فين.';

  @override
  String get loadingLocalVault => 'بنجهّز بياناتك...';

  @override
  String get goodMorning => 'صباح الخير';

  @override
  String get goodAfternoon => 'مساء الخير';

  @override
  String get goodEvening => 'مساء النور';

  @override
  String get quickAdd => 'إضافة سريعة';

  @override
  String get availableBalance => 'فلوسي دلوقتي';

  @override
  String get offline => 'أوفلاين';

  @override
  String get income => 'اللي دخللي';

  @override
  String get expenses => 'اللي صرفته';

  @override
  String get addExpense => 'سجل اللي صرفته';

  @override
  String get addIncome => 'ضيف فلوس';

  @override
  String get quickRecordExpense => 'سجل مصروف';

  @override
  String get monthlySpendingProgress => 'ملخص الشهر';

  @override
  String get monthlyBudget => 'محدد تصرف كام';

  @override
  String spentOfBudget(String spent, String budget) {
    return 'صرفت $spent من $budget';
  }

  @override
  String amountLeft(String amount) {
    return 'فاضل معاك $amount';
  }

  @override
  String get recentTransactions => 'آخر حركات فلوسك';

  @override
  String get seeAll => 'شوف الكل';

  @override
  String get noTransactionsYet => 'لسه مفيش حركات فلوس';

  @override
  String get noTransactionsSubtitle => 'ضيف فلوس أو سجّل أول مصروف عشان تبدأ.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navHistory => 'الحركات';

  @override
  String get navAnalytics => 'تحليل فلوسي';

  @override
  String get navSettings => 'الإعدادات';

  @override
  String get currencyEgp => 'ج.م';

  @override
  String get catFood => 'أكل وشرب';

  @override
  String get catTransport => 'مواصلات';

  @override
  String get catBills => 'فواتير';

  @override
  String get catHealth => 'صحة';

  @override
  String get catShopping => 'تسوق';

  @override
  String get catRent => 'إيجار';

  @override
  String get catEducation => 'تعليم';

  @override
  String get catEntertainment => 'ترفيه';

  @override
  String get catSubscriptions => 'اشتراكات';

  @override
  String get catPersonal => 'مصاريف شخصية';

  @override
  String get catOther => 'حاجات تانية';

  @override
  String get incomeSourceSalary => 'مرتب';

  @override
  String get incomeSourceExtraWork => 'شغل إضافي';

  @override
  String get incomeSourceFreelance => 'شغل Freelance';

  @override
  String get incomeSourceGift => 'هدية';

  @override
  String get incomeSourceTransfer => 'تحويل من حد';

  @override
  String get incomeSourceSale => 'بيع حاجة';

  @override
  String get incomeSourceOther => 'مصدر تاني';

  @override
  String get incomeFormTitle => 'ضيف فلوس';

  @override
  String get expenseFormTitle => 'سجل اللي صرفته';

  @override
  String get incomeAmountQuestion => 'معاك كام فلوس؟';

  @override
  String get expenseAmountQuestion => 'صرفت كام؟';

  @override
  String get incomeSourceQuestion => 'الفلوس دي جتلك منين؟';

  @override
  String get expenseCategoryQuestion => 'صرفت على إيه؟';

  @override
  String get expenseDescriptionQuestion => 'صرفت الفلوس على إيه بالظبط؟';

  @override
  String get expenseDescriptionHint => 'اكتب صرفت على إيه...';

  @override
  String get expenseDescriptionRequired => 'اكتب صرفت على إيه الأول.';

  @override
  String get customCategoryQuestion => 'إيه نوع المصروف ده؟';

  @override
  String get customCategoryHint => 'اكتب اسم التصنيف الجديد...';

  @override
  String get customCategoryNameRequired => 'اكتب اسم التصنيف الأول.';

  @override
  String get customCategoryMustBeAdded => 'ضيف التصنيف الجديد الأول.';

  @override
  String get addCustomCategory => 'إضافة تصنيف جديد';

  @override
  String get manageCustomCategories => 'إدارة التصنيفات';

  @override
  String get customCategoryAlreadyExists => 'التصنيف موجود بالفعل.';

  @override
  String get customCategoryAdded => 'تم إضافة التصنيف.';

  @override
  String get customCategoryRenamed => 'تم تعديل التصنيف.';

  @override
  String get customCategoryDeleted => 'تم حذف التصنيف.';

  @override
  String get customCategoryNotFound => 'التصنيف ده مش موجود.';

  @override
  String get noCustomCategories => 'لسه مفيش تصنيفات مضافة.';

  @override
  String get renameCategory => 'عدّل اسم التصنيف';

  @override
  String get deleteCustomCategoryTitle => 'تمسح التصنيف ده؟';

  @override
  String get deleteCustomCategoryMessage => 'متأكد إنك عايز تمسح التصنيف ده؟';

  @override
  String get customIncomeSourceQuestion => 'إيه مصدر الفلوس ده؟';

  @override
  String get customIncomeSourceHint => 'اكتب مصدر الفلوس...';

  @override
  String get customIncomeSourceRequired => 'اكتب مصدر الفلوس الأول.';

  @override
  String get done => 'تم';

  @override
  String get save => 'احفظ';

  @override
  String get expense => 'مصروف';

  @override
  String get frequentSuggestions => 'اقتراحات متكررة';

  @override
  String get viewAll => 'شوف الكل';

  @override
  String get date => 'التاريخ';

  @override
  String get notesOptional => 'ملاحظة (اختياري)';

  @override
  String get notesHint => 'اكتب أي تفاصيل تحب تفتكرها...';

  @override
  String get invalidAmount => 'اكتب مبلغ أكبر من صفر.';

  @override
  String get incomeSaved => 'تمام! الفلوس اتضافت لفلوسك.';

  @override
  String get expenseSaved => 'تمام! سجلنا اللي صرفته.';

  @override
  String get saveIncome => 'ضيف الفلوس';

  @override
  String get saveExpense => 'سجل المصروف';

  @override
  String get historyTitle => 'كل حركات فلوسي';

  @override
  String get searchTransactionsHint => 'دور على حاجة...';

  @override
  String get filterAll => 'كل الحركات';

  @override
  String get filterIncome => 'فلوس دخلتلي';

  @override
  String get filterExpenses => 'فلوس صرفتها';

  @override
  String get deleteTransactionTitle => 'تمسح الحركة دي؟';

  @override
  String get deleteTransactionMessage => 'متأكد إنك عايز تمسح الحركة دي؟';

  @override
  String get delete => 'امسح';

  @override
  String get edit => 'عدّل';

  @override
  String get cancel => 'إلغاء';

  @override
  String get transactionDeleted => 'الحركة اتمسحت.';

  @override
  String get noMatchingTransactions => 'ملقيناش حركات مطابقة';

  @override
  String get noMatchingSubtitle => 'جرّب كلمة بحث تانية أو غيّر الفلتر.';

  @override
  String get analyticsTitle => 'فلوسي راحت فين؟';

  @override
  String get monthlySpending => 'اللي صرفته الشهر ده';

  @override
  String get monthlyExpenseBreakdown => 'صرفت فلوسك على إيه؟';

  @override
  String get total => 'الإجمالي';

  @override
  String get spendingTrend => 'اتجاه صرفك';

  @override
  String monthlyComparisonLabel(String change) {
    return 'عن الشهر اللي فات: $change';
  }

  @override
  String get weekly => 'أسبوعي';

  @override
  String get monthly => 'شهري';

  @override
  String get highestSpendingCategories => 'أكتر حاجات صرفت عليها';

  @override
  String get smartSavingTip => 'نصيحة تساعدك توفّر';

  @override
  String get noAnalyticsYet => 'سجّل شوية حركات عشان نعرضلك ملخص صرفك.';

  @override
  String get smartSuggestionsTitle => 'اقتراحات ليك';

  @override
  String get mostUsedCategories => 'أكتر فئات بتصرف عليها';

  @override
  String get suggestedForRightNow => 'جرّب الحركة دي تاني';

  @override
  String get frequentlyPurchasedItems => 'حاجات بتصرف عليها كتير';

  @override
  String timesUsed(int count) {
    return '$count مرات';
  }

  @override
  String get usuallyLoggedAroundNow => 'غالبًا بتصرف على الحاجة دي.';

  @override
  String get reusePreviousTransaction => 'استخدم نفس الحركة تاني';

  @override
  String get noSuggestionsYet => 'لسه مفيش اقتراحات';

  @override
  String get noSuggestionsSubtitle =>
      'لسه محتاجين شوية حركات عشان نعرف نقترح عليك.';

  @override
  String get settingsTitle => 'الإعدادات';

  @override
  String get offlinePrivateTitle => 'بياناتك على جهازك بس';

  @override
  String get offlinePrivateSubtitle =>
      'بياناتك المالية محفوظة على جهازك. مش محتاج تعمل حساب.';

  @override
  String get preferences => 'إعداداتك';

  @override
  String get theme => 'شكل التطبيق';

  @override
  String get darkModeSubtitle => 'بدّل بين الفاتح والداكن';

  @override
  String get language => 'لغة التطبيق';

  @override
  String get languageSubtitle => 'اختار عربي أو English';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageArabic => 'العربية';

  @override
  String get currency => 'العملة';

  @override
  String get currencySubtitle => 'الجنيه المصري';

  @override
  String get notifications => 'الإشعارات';

  @override
  String get dailyReminder => 'فكّرك تسجل مصاريفك';

  @override
  String get dailyReminderSubtitle => 'تنبيه يومي على جهازك';

  @override
  String get backupAndRestore => 'نسخة احتياطية';

  @override
  String get backupDescription =>
      'اعمل نسخة احتياطية لبيانات فلوسك أو استرجع نسخة قديمة.';

  @override
  String get backup => 'نسخ احتياطي';

  @override
  String get restore => 'استعادة';

  @override
  String get backupComingSoon => 'النسخ الاحتياطي هيبقى متاح بعدين.';

  @override
  String get localAndroidNotification => 'إشعار محلي على أندرويد';

  @override
  String get reminderTime => 'تحب أفكرك الساعة كام؟';

  @override
  String get notificationPreview => 'معاينة الإشعار';

  @override
  String get reminderNotificationBody => 'متنساش تسجل اللي صرفته النهارده!';

  @override
  String get openAddExpense => 'افتح تسجيل المصروف';

  @override
  String weekOfMonth(int week) {
    return 'الأسبوع $week';
  }

  @override
  String get phaseFoundationReady => 'النسخة الأساسية جاهزة.';
}
