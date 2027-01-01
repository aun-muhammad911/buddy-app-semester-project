import 'package:buddy/admin_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Admin sections show sample users, teams and reports', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AdminPage()));
    expect(find.text('Recent Activity'), findsOneWidget);
    expect(find.text('Tournaments'), findsNothing);
    expect(find.text('City Launches'), findsNothing);
    expect(find.text('Sports Catalog'), findsNothing);

    await tester.ensureVisible(find.text('Manage Users'));
    await tester.tap(find.text('Manage Users'));
    await tester.pumpAndSettle();
    expect(find.text('Community Members'), findsOneWidget);
    expect(find.text('Sample Player'), findsOneWidget);
    expect(find.text('Premium users'), findsNothing);

    await tester.enterText(find.byType(TextField), 'Captain');
    await tester.pump();
    expect(find.text('Sample Player'), findsNothing);
    expect(find.text('Sample Captain'), findsOneWidget);

    await tester.ensureVisible(find.text('Manage Teams'));
    await tester.tap(find.text('Manage Teams'));
    await tester.pumpAndSettle();
    expect(find.text('Team Requests'), findsOneWidget);
    expect(find.text('Sample Cricket XI'), findsOneWidget);

    await tester.ensureVisible(find.text('Reports & Complaints').first);
    await tester.tap(find.text('Reports & Complaints').first);
    await tester.pumpAndSettle();
    expect(find.text('Team report'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    await tester.ensureVisible(find.text('Open'));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resolved').last);
    await tester.pumpAndSettle();
    expect(find.text('Resolved'), findsOneWidget);
  });
}
