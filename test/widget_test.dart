import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:masroofy/app/masroofy_app.dart';
import 'package:masroofy/core/constants/app_constants.dart';
import 'package:masroofy/core/di/service_locator.dart';

void main() {
  setUp(() async {
    await sl.reset();
    SharedPreferences.setMockInitialValues({});
    await initServiceLocator();
  });

  testWidgets('MasroofyApp renders foundation screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MasroofyApp());
    await tester.pumpAndSettle();

    expect(find.text(AppConstants.appName), findsOneWidget);
    expect(find.text('Phase 1 Foundation Ready'), findsOneWidget);
  });
}
