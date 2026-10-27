import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/subscription/controller/subscription_controller.dart';
import 'package:jpcstell/Screens/subscription/widgets/overview_tab.dart';

/// Avoids network calls during onInit in tests; supplies canned profile data.
class _TestSubscriptionController extends SubscriptionController {
  final List<String> cannedFeatures;

  _TestSubscriptionController({required this.cannedFeatures});

  @override
  Future<void> fetchPlans() async {}

  @override
  Future<void> fetchSubscriptionFeatures() async {
    subscriptionFeatures.assignAll(cannedFeatures);
  }
}

void main() {
  setUp(() {
    Get.testMode = true;
  });

  tearDown(() {
    Get.reset();
  });

  Future<SubscriptionController> pumpOverview(
    WidgetTester tester, {
    List<String> features = const [],
  }) async {
    final controller = Get.put<SubscriptionController>(
      _TestSubscriptionController(cannedFeatures: features),
    );

    await tester.pumpWidget(
      const GetMaterialApp(home: Scaffold(body: OverviewTab())),
    );
    await tester.pumpAndSettle();

    return controller;
  }

  testWidgets('Overview tab renders the Features checklist from the profile',
      (tester) async {
    final features = [
      'Web-based access with secure User-ID and Password login',
      'Monthly, fortnightly and annual updates delivered on schedule',
    ];
    final controller = await pumpOverview(tester, features: features);

    expect(find.text('Features'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle), findsNWidgets(features.length));
    for (final feature in features) {
      expect(find.text(feature), findsOneWidget);
    }

    // Reactive: profile data arriving later still updates the list.
    controller.subscriptionFeatures.add('A brand new feature.');
    await tester.pump();

    expect(find.text('A brand new feature.'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle),
        findsNWidgets(controller.subscriptionFeatures.length));
  });

  testWidgets('Features section is hidden when the profile has no features',
      (tester) async {
    await pumpOverview(tester);

    expect(find.text('Features'), findsNothing);
    expect(find.byIcon(Icons.check_circle), findsNothing);
  });
}
