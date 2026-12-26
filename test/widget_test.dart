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

  testWidgets('Onboarding renders step 1 matching Figma', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    expect(find.text('Log Expenses in Seconds'), findsOneWidget);
    expect(find.text('Coffee • EGP 85'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  testWidgets('Onboarding language toggle switches to Arabic RTL', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('عربي'));
    await tester.pumpAndSettle();

    expect(find.text('سجّل مصاريفك في ثوانٍ'), findsOneWidget);
    expect(find.text('تخطي'), findsOneWidget);
    expect(find.text('التالي'), findsOneWidget);

    final direction = Directionality.of(
      tester.element(find.text('سجّل مصاريفك في ثوانٍ')),
    );
    expect(direction, TextDirection.rtl);
  });
}
