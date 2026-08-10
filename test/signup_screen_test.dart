import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/signup/signup_controller.dart';
import 'package:jpcstell/Screens/signup/signup_screen.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    Get.put(SignupController());
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Signup screen renders all fields and button', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SignupScreen()));

    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Contact Number'), findsOneWidget);
    expect(find.text('Select Purpose'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
    expect(find.text('Already have an account? '), findsOneWidget);
  });

  testWidgets('Submitting empty form shows validation errors', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SignupScreen()));

    await tester.ensureVisible(find.text('Send OTP'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Send OTP'));
    await tester.pump();

    expect(find.text('Please enter full name'), findsOneWidget);
    expect(find.text('Please enter email'), findsOneWidget);
    expect(find.text('Please enter contact number'), findsOneWidget);
    expect(find.text('Please select a purpose'), findsOneWidget);
    expect(find.text('Please enter password'), findsOneWidget);
  });

  testWidgets('Purpose field opens picker and selection appears in field',
      (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SignupScreen()));

    final purposeField = find.widgetWithText(
      TextFormField,
      'Select Purpose',
    );
    await tester.ensureVisible(purposeField);
    await tester.pumpAndSettle();

    await tester.tap(purposeField);
    await tester.pumpAndSettle();

    // Bottom sheet with all 5 purposes
    expect(find.text('Why do you want to use JPC Steel?'), findsOneWidget);
    expect(find.text('Academic'), findsOneWidget);
    expect(find.text('Business'), findsOneWidget);
    expect(find.text('Government'), findsOneWidget);
    expect(find.text('R and D'), findsOneWidget);
    expect(find.text('Journalist'), findsOneWidget);

    await tester.tap(find.text('Business'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    // Selection is now displayed in the read-only field
    expect(find.text('Business'), findsOneWidget);
  });
}
