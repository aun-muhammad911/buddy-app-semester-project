import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/main.dart';
import 'package:buddy/home_page.dart';
import 'package:buddy/team_form_page.dart';

void main() {
  testWidgets('Create form checks the team name', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: TeamFormPage(sport: 'Cricket', sportIcon: Icons.sports_cricket),
      ),
    );
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -700));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create team'));
    await tester.pump();

    expect(find.text('Team name must be 2 to 60 characters.'), findsOneWidget);
  });

  testWidgets('Create tab opens the sport form', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(find.text('Choose your sport'), findsOneWidget);

    await tester.ensureVisible(find.text('Cricket'));
    await tester.tap(find.text('Cricket'));
    await tester.pumpAndSettle();
    expect(find.text('Team identity'), findsOneWidget);
    expect(find.text('Team name *'), findsOneWidget);
  });

  testWidgets('Home cards fit a short phone screen', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Create a Team'), findsOneWidget);
    expect(find.text('Join a Team'), findsOneWidget);
    expect(find.byType(Scrollable), findsNothing);
  });

  testWidgets('Home page works on a small phone', (tester) async {
    tester.view.physicalSize = const Size(360, 780);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));

    expect(find.text('Hi, Aun Muhammad'), findsOneWidget);
    expect(find.text('Create a Team'), findsOneWidget);
    expect(find.text('Join a Team'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);
    expect(find.text('Find a team'), findsOneWidget);
    expect(find.byType(Scrollable), findsNothing);
    expect(find.text('Built for athletes, by athletes'), findsNothing);

    await tester.tap(find.text('Join a Team'));
    await tester.pump();
    expect(find.text('Join a team screen will be here.'), findsOneWidget);
  });

  testWidgets('Wrong email does not open home', (tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.enterText(find.byType(TextField).at(0), 'wrong-email');
    await tester.enterText(find.byType(TextField).at(1), 'password123');
    await tester.tap(find.text('Sign In'));
    await tester.pump();

    expect(find.text('Please enter a valid email address.'), findsOneWidget);
    expect(find.text('Connect. Team up. Play.'), findsNothing);
  });

  testWidgets('Signup checks email format', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.ensureVisible(find.text('Sign up'));
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'Ali');
    await tester.enterText(find.byType(TextField).at(1), 'wrong-email');
    await tester.enterText(find.byType(TextField).at(2), 'password123');
    await tester.enterText(find.byType(TextField).at(3), 'password123');
    await tester.ensureVisible(find.text('Create Account'));
    await tester.tap(find.text('Create Account'));
    await tester.pump();

    expect(find.text('Please enter a valid email address.'), findsOneWidget);
  });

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
