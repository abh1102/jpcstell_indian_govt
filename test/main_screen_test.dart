import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/home/controller/home_controller.dart';
import 'package:jpcstell/Screens/main/main_controller.dart';
import 'package:jpcstell/Screens/main/main_screen.dart';
import 'package:jpcstell/Screens/main/widgets/main_bottom_bar.dart';

void main() {
  setUp(() {
    Get.testMode = true;
    Get.put(MainController());
  });

  tearDown(() {
    Get.reset();
  });

  Finder tabLabel(String label) => find.descendant(
        of: find.byType(MainBottomBar),
        matching: find.text(label),
      );

  testWidgets('Bottom bar shows all four tabs', (tester) async {
    Get.put(HomeController());

    await tester.pumpWidget(const GetMaterialApp(home: MainScreen()));
    await tester.pumpAndSettle();

    expect(tabLabel('Price'), findsOneWidget);
    expect(tabLabel('Report'), findsOneWidget);
    expect(tabLabel('Support'), findsOneWidget);
    expect(find.byIcon(Icons.home_rounded), findsOneWidget);

    // Cancel the carousel timer before the test ends
    Get.delete<HomeController>(force: true);
  });

  testWidgets('Home tab is default and tapping tabs switches content',
      (tester) async {
    Get.put(HomeController());

    await tester.pumpWidget(const GetMaterialApp(home: MainScreen()));
    await tester.pumpAndSettle();

    // Home is the default landing tab (real home content)
    expect(find.text('Hello, User'), findsOneWidget);
    expect(find.text('Key Indicators'), findsOneWidget);

    await tester.tap(tabLabel('Price'));
    await tester.pumpAndSettle();
    expect(find.text('Live steel prices will appear here.'), findsOneWidget);

    await tester.tap(tabLabel('Report'));
    await tester.pumpAndSettle();
    expect(find.text('Your reports will appear here.'), findsOneWidget);

    await tester.tap(tabLabel('Support'));
    await tester.pumpAndSettle();
    expect(find.text('Our support team will appear here.'), findsOneWidget);

    // Back to Home via the floating home button
    await tester.tap(find.byIcon(Icons.home_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Hello, User'), findsOneWidget);

    // Cancel the carousel timer before the test ends
    Get.delete<HomeController>(force: true);
  });
}
