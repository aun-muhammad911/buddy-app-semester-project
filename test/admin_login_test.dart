import 'package:buddy/admin_page.dart';
import 'package:buddy/admin_login_page.dart';
import 'package:buddy/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Admin login fits a small phone and shows errors in the form', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: AdminLoginPage()));
    await tester.ensureVisible(
      find.text('Admin access is separate from user login'),
    );
    expect(
      find.text('Admin access is separate from user login'),
      findsOneWidget,
    );

    await tester.enterText(find.byType(TextField).at(0), 'wrong-email');
    await tester.enterText(find.byType(TextField).at(1), 'password');
    await tester.ensureVisible(find.text('Enter Admin Panel'));
    await tester.tap(find.text('Enter Admin Panel'));
    await tester.pump();
    expect(find.text('Please enter a valid email address.'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('Admin email stays out of user login', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.enterText(find.byType(TextField).at(0), 'admin@gamebuddy.com');
    await tester.enterText(find.byType(TextField).at(1), 'Admin@123');
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Please use Admin Login.'), findsOneWidget);
    expect(find.text('Connect. Team up. Play.'), findsNothing);
  });

  testWidgets('Fixed admin login opens dashboard', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.text('Admin Login'));
    await tester.tap(find.text('Admin Login'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'admin@gamebuddy.com');
    await tester.enterText(find.byType(TextField).at(1), 'Admin@123');
    await tester.tap(find.text('Enter Admin Panel'));
    await tester.pumpAndSettle();

    expect(find.byType(AdminPage), findsOneWidget);
    expect(find.text('Users'), findsOneWidget);

    await tester.tap(find.byTooltip('Logout'));
    await tester.pumpAndSettle();
    expect(find.text('Enter Admin Panel'), findsOneWidget);
    expect(find.byType(AdminPage), findsNothing);
  });

  testWidgets('Wrong admin password does not open dashboard', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.text('Admin Login'));
    await tester.tap(find.text('Admin Login'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'admin@gamebuddy.com');
    await tester.enterText(find.byType(TextField).at(1), 'wrong');
    await tester.tap(find.text('Enter Admin Panel'));
    await tester.pump();

    expect(find.text('Incorrect admin email or password.'), findsOneWidget);
    expect(find.byType(AdminPage), findsNothing);
  });
}
