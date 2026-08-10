import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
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
    await tester.pumpWidget(const GetMaterialApp(home: MainScreen()));

    expect(tabLabel('Price'), findsOneWidget);
    expect(tabLabel('Home'), findsOneWidget);
    expect(tabLabel('Report'), findsOneWidget);
    expect(tabLabel('Support'), findsOneWidget);
  });

  testWidgets('Home tab is default and tapping tabs switches content',
      (tester) async {
    await tester.pumpWidget(const GetMaterialApp(home: MainScreen()));

    // Home is the default landing tab
    expect(find.text('Your home feed will appear here.'), findsOneWidget);

    await tester.tap(tabLabel('Price'));
    await tester.pumpAndSettle();
    expect(find.text('Live steel prices will appear here.'), findsOneWidget);

    await tester.tap(tabLabel('Report'));
    await tester.pumpAndSettle();
    expect(find.text('Your reports will appear here.'), findsOneWidget);

    await tester.tap(tabLabel('Support'));
    await tester.pumpAndSettle();
    expect(find.text('Our support team will appear here.'), findsOneWidget);

    // And back to Home
    await tester.tap(tabLabel('Home'));
    await tester.pumpAndSettle();
    expect(find.text('Your home feed will appear here.'), findsOneWidget);
  });
}
