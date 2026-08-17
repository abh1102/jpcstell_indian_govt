import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/signup/signup_controller.dart';
import 'package:jpcstell/Screens/verify_otp/verify_otp_controller.dart';
import 'package:jpcstell/Screens/verify_otp/verify_otp_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    Get.testMode = true;
    Get.put(SignupController());
    Get.put(VerifyOtpController());
  });

  tearDown(() {
    Get.reset();
  });

  testWidgets('Verify OTP screen renders fields and button', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: VerifyOtpScreen()));

    expect(find.text('Verify OTP'), findsOneWidget);
    expect(find.text('Enter OTP'), findsOneWidget);
    expect(find.text('Verify'), findsOneWidget);
    expect(find.text('Resend OTP'), findsOneWidget);
  });

  testWidgets('Submitting empty OTP shows validation error', (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: VerifyOtpScreen()));

    await tester.ensureVisible(find.text('Verify'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Verify'));
    await tester.pump();

    expect(find.text('Please enter OTP'), findsOneWidget);
  });
}
