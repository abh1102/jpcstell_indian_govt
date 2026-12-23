import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:jpcstell/Screens/subscription/controller/subscription_controller.dart';
import 'package:jpcstell/Screens/subscription/widgets/archive_tab.dart';
import 'package:jpcstell/Screens/subscription/widgets/tab_row.dart';

class _PlansController extends SubscriptionController {
  @override
  Future<void> fetchPlans() async {}
  @override
  Future<void> fetchSubscriptionFeatures() async {}
}

void main() {
  tearDown(() => Get.reset());

  testWidgets('Archive opens as the third subscription tab', (tester) async {
    Get.testMode = true;
    final controller = Get.put<SubscriptionController>(_PlansController());
    await tester.pumpWidget(
      GetMaterialApp(
        home: Scaffold(
          body: Obx(
            () => Column(
              children: [
                TabRow(
                  selectedIndex: controller.selectedTab.value,
                  onTap: controller.selectTab,
                ),
                if (controller.selectedTab.value == 2)
                  const Expanded(child: ArchiveTab()),
              ],
            ),
          ),
        ),
      ),
    );
    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Plan'), findsOneWidget);
    await tester.tap(find.text('Archive'));
    await tester.pumpAndSettle();
    expect(controller.selectedTab.value, 2);
    expect(find.text('No archived reports available.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
