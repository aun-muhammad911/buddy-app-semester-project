import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/main.dart';

void main() {
  testWidgets('Login opens the simple home screen', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Sign In'), findsOneWidget);

    await tester.enterText(find.byType(TextField).at(0), 'test@example.com');
    await tester.enterText(find.byType(TextField).at(1), 'password123');
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    expect(find.text('Connect. Team up. Play.'), findsOneWidget);

    await tester.tap(find.text('Join'));
    await tester.pump();
    expect(find.text('Join a team screen will be here.'), findsOneWidget);
  });
}
