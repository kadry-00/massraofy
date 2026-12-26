import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:masroofy/app/masroofy_app.dart';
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

  testWidgets('Language toggle switches Splash and Onboarding to Arabic RTL', (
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
  });
}
