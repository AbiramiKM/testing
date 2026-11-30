import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/main.dart';

void main() {
  testWidgets('submits a valid phone number', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(EditableText), '9876543210');
    await tester.tap(find.text('Submit'));
    await tester.pump();

    expect(find.text('Phone number submitted successfully'), findsOneWidget);
  });
}
