import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:masroofy/app/app_router.dart';
import 'package:masroofy/app/masroofy_app.dart';
import 'package:masroofy/core/constants/app_constants.dart';
import 'package:masroofy/core/di/service_locator.dart';

void main() {
  setUp(() async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({});
    await initServiceLocator();
  });

  testWidgets('Splash renders Figma elements and navigates to Onboarding', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    expect(find.text('Offline Ready'), findsOneWidget);
    expect(find.text('Masroofy'), findsOneWidget);
    expect(find.text('Getting your data ready...'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Track Your Money in Seconds'), findsOneWidget);
    expect(find.text('Coffee • EGP 85'), findsOneWidget);
  });

  testWidgets('Dashboard renders core Figma sections when onboarding is done', (
    WidgetTester tester,
  ) async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('My Current Balance'), findsOneWidget);
    expect(find.text('Monthly Overview'), findsOneWidget);
    expect(find.text('Recent Money Activity'), findsOneWidget);
    expect(find.text('Record Expense'), findsWidgets);
    expect(find.text('Add Money'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Activity'), findsOneWidget);
    expect(find.text('Insights'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Add Transaction screen opens from Dashboard and renders form', (
    WidgetTester tester,
  ) async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add Money'));
    await tester.pumpAndSettle();

    expect(find.text('How much money did you get?'), findsOneWidget);
    expect(find.text('Where did this money come from?'), findsOneWidget);
    expect(find.text('Salary'), findsOneWidget);
    expect(find.text('Food & Drink'), findsNothing);
    expect(find.text('What did you spend it on?'), findsNothing);
  });

  testWidgets('Expense form shows expense categories but no income sources', (
    WidgetTester tester,
  ) async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Record Expense').first);
    await tester.pumpAndSettle();

    expect(find.text('How much did you spend?'), findsOneWidget);
    expect(find.text('What did you spend it on?'), findsOneWidget);
    expect(find.text('Food & Drink'), findsOneWidget);
    expect(find.text('Where did this money come from?'), findsNothing);
    expect(find.text('Salary'), findsNothing);
  });

  testWidgets('Income form uses Egyptian Arabic and RTL direction', (
    WidgetTester tester,
  ) async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('ضيف فلوس'));
    await tester.pumpAndSettle();

    final sourceQuestion = find.text('الفلوس دي جتلك منين؟');
    expect(sourceQuestion, findsOneWidget);
    expect(find.text('معاك كام فلوس؟'), findsOneWidget);
    expect(find.text('أكل وشرب'), findsNothing);
    expect(
      Directionality.of(tester.element(sourceQuestion)),
      TextDirection.rtl,
    );

    await tester.ensureVisible(find.text('مصدر تاني'));
    await tester.tap(find.text('مصدر تاني'));
    await tester.pumpAndSettle();
    expect(find.text('إيه مصدر الفلوس ده؟'), findsOneWidget);
    expect(find.text('صرفت الفلوس على إيه بالظبط؟'), findsNothing);
    expect(find.text('صرفت على إيه؟'), findsNothing);
  });

  testWidgets(
    'Expense description is required and custom categories persist after returning',
    (WidgetTester tester) async {
      await sl.reset();
      SharedPreferences.setMockInitialValues({
        AppConstants.keyOnboardingDone: true,
      });
      await initServiceLocator();

      await tester.pumpWidget(const MasroofyApp());
      await tester.pumpAndSettle();
      await tester.tap(find.text('عربي'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('ابدأ الآن'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('سجل مصروف').first);
      await tester.pumpAndSettle();

      expect(find.text('صرفت الفلوس على إيه بالظبط؟'), findsOneWidget);
      await tester.enterText(find.byType(TextFormField).first, '500');
      final saveExpenseButton = find.widgetWithText(
        ElevatedButton,
        'سجل المصروف',
      );
      await tester.ensureVisible(saveExpenseButton);
      await tester.tap(saveExpenseButton);
      await tester.pumpAndSettle();
      expect(find.text('اكتب صرفت على إيه الأول.'), findsOneWidget);

      await tester.ensureVisible(find.text('حاجات تانية'));
      await tester.tap(find.text('حاجات تانية'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('إيه نوع المصروف ده؟'));
      await tester.enterText(
        find.byType(TextFormField).at(1),
        '  صيانة   العربية  ',
      );
      final addCategoryButton = find.widgetWithText(
        ElevatedButton,
        'إضافة تصنيف جديد',
      );
      await tester.ensureVisible(addCategoryButton);
      await tester.tap(addCategoryButton);
      await tester.pumpAndSettle();
      expect(find.text('صيانة العربية'), findsOneWidget);
      expect(find.text('صرفت الفلوس على إيه بالظبط؟'), findsOneWidget);

      await tester.ensureVisible(find.text('حاجات تانية'));
      await tester.tap(find.text('حاجات تانية'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('إيه نوع المصروف ده؟'));
      await tester.enterText(find.byType(TextFormField).at(1), 'صيانة العربية');
      await tester.ensureVisible(addCategoryButton);
      await tester.tap(addCategoryButton);
      await tester.pumpAndSettle();
      expect(find.text('التصنيف موجود بالفعل.'), findsOneWidget);

      await tester.ensureVisible(find.text('صيانة العربية').first);
      await tester.tap(find.text('صيانة العربية').first);
      await tester.pumpAndSettle();
      await tester.enterText(
        find.byType(TextFormField).at(1),
        'تغيير زيت العربية',
      );
      await tester.ensureVisible(saveExpenseButton);
      await tester.tap(saveExpenseButton);
      await tester.pumpAndSettle();

      await tester.tap(find.text('سجل مصروف').first);
      await tester.pumpAndSettle();
      expect(find.text('صيانة العربية'), findsOneWidget);
    },
  );

  testWidgets('Transaction History opens from Dashboard and renders filters', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Activity'));
    await tester.pumpAndSettle();

    expect(find.text('All Activity'), findsOneWidget);
    expect(find.text('Money Spent'), findsOneWidget);
    expect(find.text('Money In'), findsOneWidget);
  });

  testWidgets('Analytics screen opens from Dashboard and renders charts', (
    WidgetTester tester,
  ) async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Insights'));
    await tester.pumpAndSettle();

    expect(find.text('Money Spent This Month'), findsOneWidget);
    expect(find.text('What Did I Spend My Money On?'), findsOneWidget);
    expect(find.text('Spending Trend'), findsOneWidget);
    expect(find.text('Your Top Spending Categories'), findsOneWidget);
  });

  testWidgets('Smart Suggestions opens from Quick Add on Dashboard', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(800, 360);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);

    await sl.reset();
    SharedPreferences.setMockInitialValues({
      AppConstants.keyOnboardingDone: true,
    });
    await initServiceLocator();

    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Quick Add'));
    await tester.pumpAndSettle();

    expect(find.text('Suggestions for You'), findsOneWidget);
  });

  testWidgets('Language toggle switches Splash to Arabic RTL', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();

    expect(find.text('جاهز أوفلاين'), findsOneWidget);
    expect(find.text('مصروفي'), findsOneWidget);

    final direction = Directionality.of(tester.element(find.text('مصروفي')));
    expect(direction, TextDirection.rtl);
    expect(AppRouter.dashboard, '/dashboard');
  });
}
