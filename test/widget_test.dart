import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aarogya/main.dart';
import 'package:aarogya/view/body/home_screen.dart';
import 'package:aarogya/view/doctor/doctor_dashboard_screen.dart';
import 'package:aarogya/view/shared/splash_screen.dart';

void _setPhoneViewport(WidgetTester tester) {
  tester.view.physicalSize = const Size(800, 932);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
}

void main() {
  testWidgets('SplashScreen transitions cleanly into LoginPage', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const MyApp());
    expect(find.byType(SplashScreen), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.byType(SplashScreen), findsNothing);
    expect(find.text('Login'), findsOneWidget);
  });

  testWidgets('Patient login routes to existing HomePage and tabs work', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('Login'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'patient@aarogya.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Aarogya@123',
    );
    await tester.ensureVisible(find.text('Log in'));
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    // Patient enters the existing HomePage (Patient Dashboard)
    expect(find.byType(HomePage), findsOneWidget);
    expect(find.byType(DoctorDashboardScreen), findsNothing);
    expect(find.text('Hello, Aarav'), findsOneWidget);
    expect(find.text('Upcoming Appointment'), findsOneWidget);

    // Switch to Appointments tab
    await tester.tap(find.text('Appointments'));
    await tester.pumpAndSettle();
    expect(find.text('My Appointments'), findsOneWidget);

    // Switch to Records tab & check Medicines sub-tab
    await tester.tap(find.text('Records'));
    await tester.pumpAndSettle();
    expect(find.text('Medical Records & Medicines'), findsOneWidget);
    await tester.tap(find.text('Medicines'));
    await tester.pumpAndSettle();
    expect(find.text('Paracetamol (Cetamol)'), findsOneWidget);

    // Switch to Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('My Profile'), findsOneWidget);
  });

  testWidgets('Doctor login routes to separate DoctorDashboardScreen', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'doctor@aarogya.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Aarogya@123',
    );
    await tester.ensureVisible(find.text('Log in'));
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    // Doctor enters separate DoctorDashboardScreen, never Patient HomePage
    expect(find.byType(DoctorDashboardScreen), findsOneWidget);
    expect(find.byType(HomePage), findsNothing);
    expect(find.text('Doctor Portal'), findsOneWidget);
    expect(find.text('Pending Appointment Requests'), findsOneWidget);

    // Navigate Doctor Schedule tab
    await tester.tap(find.text('Schedule'));
    await tester.pumpAndSettle();
    expect(find.text('Availability & Schedule'), findsOneWidget);

    // Navigate Doctor Profile tab
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(find.text('Doctor Profile'), findsOneWidget);
    expect(find.text('Professional Credentials'), findsOneWidget);
  });

  testWidgets('Registration flow routes Doctor role to DoctorDashboardScreen', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Sign up Now'));
    await tester.tap(find.text('Sign up Now'));
    await tester.pumpAndSettle();

    expect(find.text('Join Aarogya'), findsOneWidget);
    await tester.tap(find.text("I'm a Doctor"));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    // Fill registration form
    final fields = find.byType(TextField);
    await tester.enterText(fields.at(0), 'Maya');
    await tester.enterText(fields.at(1), 'Tamang');
    await tester.enterText(fields.at(2), 'maya.doc@aarogya.com');
    await tester.enterText(fields.at(3), '9841998877');
    await tester.enterText(fields.at(4), 'Secret123');
    await tester.enterText(fields.at(5), 'Secret123');

    await tester.ensureVisible(find.widgetWithText(ElevatedButton, 'Sign up'));
    await tester.tap(find.widgetWithText(ElevatedButton, 'Sign up'));
    await tester.pumpAndSettle();

    // Choose verification method
    expect(find.text('Verify Your Account'), findsOneWidget);
    await tester.tap(find.text('Email'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Send Verification Code'));
    await tester.pumpAndSettle();

    // Enter 6-digit OTP
    expect(find.text('Enter Verification Code'), findsOneWidget);
    final otpBoxes = find.byType(TextField);
    for (int i = 0; i < 6; i++) {
      await tester.enterText(otpBoxes.at(i), '${i + 1}');
    }
    await tester.tap(find.text('Verify Code'));
    await tester.pumpAndSettle();

    // Verify Doctor account lands on DoctorDashboardScreen
    expect(find.byType(DoctorDashboardScreen), findsOneWidget);
    expect(find.text('Dr. Maya Tamang'), findsOneWidget);
  });

  testWidgets('Patient new feature screens open cleanly without errors', (
    WidgetTester tester,
  ) async {
    _setPhoneViewport(tester);
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'patient@aarogya.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'Aarogya@123',
    );
    await tester.ensureVisible(find.text('Log in'));
    await tester.tap(find.text('Log in'));
    await tester.pumpAndSettle();

    // Open Live Queue from Health Services
    await tester.ensureVisible(find.text('Live Queue'));
    await tester.tap(find.text('Live Queue'));
    await tester.pumpAndSettle();
    expect(find.text('Live Queue Status'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Health & Wellness Hub
    await tester.ensureVisible(find.text('Health & Wellness'));
    await tester.tap(find.text('Health & Wellness'));
    await tester.pumpAndSettle();
    expect(find.text('Health & Wellness'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Family Care
    await tester.ensureVisible(find.text('Family Care'));
    await tester.tap(find.text('Family Care'));
    await tester.pumpAndSettle();
    expect(find.text('Family Care Profiles'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open Profile -> Settings -> Privacy & Consent
    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Privacy & Information Security'), findsOneWidget);

    await tester.tap(find.text('Consent & Privacy Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Consent Management'), findsOneWidget);
  });
}
