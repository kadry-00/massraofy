import 'package:flutter_test/flutter_test.dart';

import 'package:masroofy/app/masroofy_app.dart';

void main() {
  testWidgets('MasroofyApp smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MasroofyApp());

    expect(find.text('Masroofy'), findsOneWidget);
  });
}
