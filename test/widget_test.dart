import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:loundry_sepatu/main.dart'; // Sesuaikan dengan `name` di pubspec.yaml

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build app
    await tester.pumpWidget(const MyApp());

    // Kamu bisa ubah test sesuai fitur kamu nanti
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
