import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testing/main.dart';

void main() {
  testWidgets('opens the comics home page after valid OTP verification', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(EditableText), '9876543210');
    await tester.tap(find.text('Submit'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(EditableText), '123456');
    await tester.tap(find.text('Verify OTP'));
    await tester.pumpAndSettle();

    expect(find.text('ComicVerse'), findsOneWidget);
    expect(find.text('YOUR NEXT\nADVENTURE AWAITS'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Trending now'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('New & popular'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('New & popular'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });
}
