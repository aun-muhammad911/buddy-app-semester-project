import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:buddy/main.dart';
import 'package:buddy/home_page.dart';
import 'package:buddy/join_teams_page.dart';
import 'package:buddy/requests_page.dart';
import 'package:buddy/team_form_page.dart';

void main() {
  testWidgets('Created sample opens the Match Page from details', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RequestsPage()));
    await tester.tap(find.text('Created'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Details'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView).last, const Offset(0, -400));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Match Page'));
    await tester.pumpAndSettle();

    expect(find.text('SAMPLE CRICKET MATCH'), findsOneWidget);
    expect(find.text('Team Members'), findsOneWidget);
    expect(find.text('Sample Captain'), findsOneWidget);
    expect(find.text('Player'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE TEAM'), findsOneWidget);
  });

  testWidgets('Buddies sample card opens details without a real action', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RequestsPage()));
    await tester.tap(find.text('Buddies'));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE GAMEBUDDY'), findsOneWidget);
    expect(find.text('Accepted'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Details'));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE GAMEBUDDY DETAILS'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('PLAYED MATCHES'), findsOneWidget);
    await tester.tap(find.byTooltip('Close buddy details'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Direct Chat'));
    await tester.pump();
    expect(
      find.text(
        'This is a sample GameBuddy. This action is not available yet.',
      ),
      findsOneWidget,
    );
    expect(find.text('Accepted'), findsOneWidget);
  });

  testWidgets('Sent sample request stays pending after cancel preview', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RequestsPage()));
    await tester.tap(find.text('Sent'));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE SENT REQUEST'), findsOneWidget);
    expect(find.text('Model Town Cricket XI'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Cancel request?'), findsOneWidget);
    await tester.tap(find.text('Keep request'));
    await tester.pumpAndSettle();
    expect(find.text('Pending'), findsOneWidget);

    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel request'));
    await tester.pump();
    expect(
      find.text('Sample sent request only. Nothing was cancelled.'),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('Invite preview keeps its pending status', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RequestsPage()));
    await tester.tap(find.text('Invites'));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE CAPTAIN INVITE'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Join match'));
    await tester.pump();
    expect(
      find.text('Sample invite only. No invitation was accepted.'),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsOneWidget);
    ScaffoldMessenger.of(
      tester.element(find.byType(RequestsPage)),
    ).removeCurrentSnackBar();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Decline'));
    await tester.pumpAndSettle();
    expect(find.text('Decline invite?'), findsOneWidget);
    await tester.tap(find.text('Keep invite'));
    await tester.pumpAndSettle();
    expect(find.text('Pending'), findsOneWidget);

    await tester.tap(find.text('Decline'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Decline').last);
    await tester.pump();
    expect(
      find.text('Sample invite only. No invitation was declined.'),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('Manage sample request does not change status', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RequestsPage()));
    expect(find.text('SAMPLE PLAYER REQUEST'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -500));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Approve'));
    await tester.pump();
    expect(
      find.text('Sample request only. No player was approved.'),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsOneWidget);
    ScaffoldMessenger.of(
      tester.element(find.byType(RequestsPage)),
    ).removeCurrentSnackBar();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();
    expect(find.text('Reject request?'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Pending'), findsOneWidget);

    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reject').last);
    await tester.pump();
    expect(
      find.text('Sample request only. No player was rejected.'),
      findsOneWidget,
    );
    expect(find.text('Pending'), findsOneWidget);
  });

  testWidgets('Created team card fits a small phone', (tester) async {
    tester.view.physicalSize = const Size(320, 568);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: RequestsPage()));
    await tester.tap(find.text('Created'));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Team Chat'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('Requests page opens from create form and switches tabs', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: TeamFormPage(sport: 'Cricket', sportIcon: Icons.sports_cricket),
      ),
    );
    await tester.tap(find.text('Requests'));
    await tester.pumpAndSettle();

    expect(find.text('Manage your teams and requests.'), findsOneWidget);
    expect(find.text('SAMPLE PLAYER REQUEST'), findsOneWidget);
    await tester.tap(find.text('Created'));
    await tester.pump();
    expect(find.text('SAMPLE TEAM'), findsOneWidget);
    expect(find.text('Lahore Weekend XI'), findsOneWidget);
    await tester.tap(find.text('Details'));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE CREATED TEAM'), findsOneWidget);
    expect(find.text('JOINED PLAYERS'), findsOneWidget);
    await tester.tap(find.byTooltip('Close team details'));
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE CREATED TEAM'), findsNothing);
    await tester.tap(find.text('Joined'));
    await tester.pump();
    expect(find.text('DHA Football Squad'), findsOneWidget);
    await tester.tap(find.text('Details'));
    await tester.pumpAndSettle();
    expect(find.text('Team Members'), findsOneWidget);
    expect(find.text('Sample Captain'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('SAMPLE TEAM'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('CREATE A TEAM'), findsOneWidget);
  });

  testWidgets('Profile shows website sections and checks required bio', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(
        home: HomePage(name: 'Ali Raza', email: 'ali@example.com'),
      ),
    );
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    expect(find.text('About you'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Location'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Location'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Sports profile'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Sports profile'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Privacy settings'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Privacy settings'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Contact info'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Contact info'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Save profile'),
      350,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Save profile'));
    await tester.pump();
    await tester.scrollUntilVisible(
      find.text('Bio / About Me'),
      -350,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('Enter a short bio.'), findsOneWidget);
  });

  testWidgets('Join page filters sample teams by area and search', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const MaterialApp(home: HomePage()));
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cricket'));
    await tester.pumpAndSettle();

    expect(find.text('Available teams'), findsOneWidget);
    expect(find.text('No Cricket teams found'), findsOneWidget);

    await tester.tap(find.text('Choose your Lahore area').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gulberg / Liberty').last);
    await tester.pumpAndSettle();
    expect(find.text('Gulberg Cricket Club'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'no match');
    await tester.pump();
    expect(find.text('No Cricket teams found'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.pump();
    await tester.drag(
      find
          .descendant(
            of: find.byType(JoinTeamsPage),
            matching: find.byType(ListView),
          )
          .first,
      const Offset(0, -900),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tap for details'));
    await tester.pumpAndSettle();

    expect(find.text('MATCH DATE'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -700));
    await tester.pumpAndSettle();
    expect(find.text('Joined Players'), findsOneWidget);
    expect(find.text('Request to Join'), findsOneWidget);
    await tester.tap(find.byTooltip('Close team details'));
    await tester.pumpAndSettle();
    expect(find.text('MATCH DATE'), findsNothing);
  });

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
    expect(find.text('Choose your sport'), findsOneWidget);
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
    expect(find.text('Choose your sport'), findsOneWidget);
  });
}
