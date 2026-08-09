import 'package:flutter_test/flutter_test.dart';
import 'package:jpcstell/Screens/login/logiscreen.dart';
import 'package:jpcstell/Screens/splash/splash_screen.dart';
import 'package:jpcstell/app.dart';

void main() {
  testWidgets('splash screen navigates to login after the 3s timer',
      (tester) async {
    await tester.pumpWidget(const JpcSteelApp());

    // Splash is showing initially.
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(LoginScreen), findsNothing);

    // Advance past the 3-second splash timer and let the transition settle.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();

    // The app should now be on the login screen.
    expect(find.byType(LoginScreen), findsOneWidget,
        reason: 'App should have navigated from splash to login');
    expect(find.byType(SplashScreen), findsNothing);
  });
}
