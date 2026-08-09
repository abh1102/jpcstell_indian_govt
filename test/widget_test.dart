// Smoke test: the app boots and shows the splash screen.

import 'package:flutter_test/flutter_test.dart';
import 'package:jpcstell/Screens/splash/splash_screen.dart';
import 'package:jpcstell/app.dart';

void main() {
  testWidgets('App boots and shows the splash screen', (tester) async {
    await tester.pumpWidget(const JpcSteelApp());

    expect(find.byType(SplashScreen), findsOneWidget);

    // Let the splash timer fire so no timers are left pending.
    await tester.pump(const Duration(seconds: 4));
    await tester.pumpAndSettle();
  });
}
