import 'package:buddy/admin_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Admin tabs stay visible and open each section at the top', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AdminPage()));
    final usersTab = find.widgetWithText(ChoiceChip, 'Manage Users');
    await tester.ensureVisible(usersTab);
    await tester.tap(usersTab);
    await tester.pumpAndSettle();

    final list = tester.widget<ListView>(find.byType(ListView));
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(list.controller!.offset, greaterThan(0));
    expect(tester.getTopLeft(usersTab).dy, lessThan(200));

    final teamsTab = find.widgetWithText(ChoiceChip, 'Manage Teams');
    await tester.ensureVisible(teamsTab);
    await tester.tap(teamsTab);
    await tester.pumpAndSettle();
    expect(list.controller!.offset, 0);
    expect(find.text('Team Requests'), findsOneWidget);

    final reportsTab = find.widgetWithText(ChoiceChip, 'Reports & Complaints');
    await tester.ensureVisible(reportsTab);
    await tester.tap(reportsTab);
    await tester.pumpAndSettle();
    expect(find.text('Team report'), findsOneWidget);
  });

  testWidgets('Sample admin actions update lists and dashboard', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AdminPage()));

    Future<void> openSection(String name) async {
      final chip = find.widgetWithText(ChoiceChip, name);
      await tester.ensureVisible(chip);
      await tester.tap(chip);
      await tester.pumpAndSettle();
    }

    await openSection('Manage Users');
    await tester.ensureVisible(find.text('Block').first);
    await tester.tap(find.text('Block').first);
    await tester.pumpAndSettle();
    expect(find.text('Blocked'), findsOneWidget);

    await tester.ensureVisible(find.text('Remove').first);
    await tester.tap(find.text('Remove').first);
    await tester.pumpAndSettle();
    expect(find.text('Sample Player'), findsNothing);

    await openSection('Manage Teams');
    await tester.ensureVisible(find.text('Delete team').first);
    await tester.tap(find.text('Delete team').first);
    await tester.pumpAndSettle();
    expect(find.text('Sample Cricket XI'), findsNothing);

    await openSection('Reports & Complaints');
    await tester.ensureVisible(find.text('Open'));
    await tester.tap(find.text('Open'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Resolved').last);
    await tester.pumpAndSettle();

    await openSection('Dashboard Overview');
    expect(
      tester.widget<AdminCard>(find.widgetWithText(AdminCard, 'Users')).value,
      '1',
    );
    expect(
      tester.widget<AdminCard>(find.widgetWithText(AdminCard, 'Teams')).value,
      '1',
    );
    expect(
      tester
          .widget<AdminCard>(find.widgetWithText(AdminCard, 'Open reports'))
          .value,
      '0',
    );
    expect(find.text('Blocked Sample Player'), findsOneWidget);
    expect(find.text('Deleted Sample Cricket XI'), findsOneWidget);
  });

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
