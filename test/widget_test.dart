import 'package:flutter_test/flutter_test.dart';

import 'package:michelin_tire_companion/app.dart';

void main() {
  testWidgets('App loads home page', (WidgetTester tester) async {
    await tester.pumpWidget(const TireGuardianApp());

    expect(find.text('Michelin Tire Companion'), findsOneWidget);
  });
}
