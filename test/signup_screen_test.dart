import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/signup/signup_controller.dart';
import 'package:jpcstell/Screens/signup/signup_screen.dart';

void main() {
  late SignupController controller;

  setUp(() {
    Get.testMode = true;
    controller = Get.put(SignupController());
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Signup screen renders fields and Send OTP button', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SignupScreen()));

    expect(find.text('Create Account'), findsOneWidget);
    expect(find.text('Full Name'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Contact Number'), findsOneWidget);
    expect(find.text('Company Name (optional)'), findsOneWidget);
    expect(find.text('GST Number (optional)'), findsOneWidget);
    expect(find.text('PAN Number (optional)'), findsOneWidget);
    expect(find.text('State (optional)'), findsOneWidget);
    expect(find.text('Address (optional)'), findsOneWidget);
    expect(find.text('GST Document (optional)'), findsOneWidget);
    expect(find.text('Send OTP'), findsOneWidget);
    expect(find.text('Register'), findsNothing);
  });

  testWidgets('Button changes to Register after OTP is verified', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SignupScreen()));

    expect(find.text('Send OTP'), findsOneWidget);

    controller.markOtpVerified();
    await tester.pump();

    expect(find.text('Register'), findsOneWidget);
    expect(find.text('Send OTP'), findsNothing);
  });

  testWidgets('Register validates required fields', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: SignupScreen()));

    controller.markOtpVerified();
    await tester.pump();

    await tester.ensureVisible(find.text('Register'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Register'));
    await tester.pump();

    expect(find.text('Please enter full name'), findsOneWidget);
    expect(find.text('Please enter email'), findsOneWidget);
    expect(find.text('Please enter contact number'), findsOneWidget);
    expect(find.text('Please select a purpose'), findsOneWidget);
    expect(find.text('Please enter password'), findsOneWidget);
  });
}
