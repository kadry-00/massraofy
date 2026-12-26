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
    expect(find.text('Loading local vault...'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.text('Log Expenses in Seconds'), findsOneWidget);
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

    expect(find.text('Available Balance'), findsOneWidget);
    expect(find.text('Monthly Spending Progress'), findsOneWidget);
    expect(find.text('Recent Transactions'), findsOneWidget);
    expect(find.text('Add Expense'), findsWidgets);
    expect(find.text('Add Income'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('History'), findsOneWidget);
    expect(find.text('Analytics'), findsOneWidget);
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

    await tester.tap(find.text('Add Income'));
    await tester.pumpAndSettle();

    expect(find.text('Add Transaction'), findsOneWidget);
    expect(find.text('Expense'), findsOneWidget);
    expect(find.text('Income'), findsOneWidget);
    expect(find.text('Save Transaction'), findsOneWidget);
  });

  testWidgets('Transaction History opens from Dashboard and renders filters', (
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

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();

    expect(find.text('All'), findsOneWidget);
    expect(find.text('Expenses'), findsWidgets);
    expect(find.text('Income'), findsWidgets);
    expect(find.text('Groceries'), findsOneWidget);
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

    await tester.tap(find.text('Analytics'));
    await tester.pumpAndSettle();

    expect(find.text('Monthly Spending'), findsOneWidget);
    expect(find.text('Monthly Expense Breakdown'), findsOneWidget);
    expect(find.text('Spending Trend'), findsOneWidget);
    expect(find.text('Highest Spending Categories'), findsOneWidget);
  });

  testWidgets('Smart Suggestions opens from Quick Add on Dashboard', (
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

    await tester.tap(find.text('Quick Add'));
    await tester.pumpAndSettle();

    expect(find.text('Smart Suggestions'), findsOneWidget);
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

    final direction = Directionality.of(
      tester.element(find.text('مصروفي')),
    );
    expect(direction, TextDirection.rtl);
    expect(AppRouter.dashboard, '/dashboard');
  });
}
