import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controller/subscription_controller.dart';
import '../widgets/tab_row.dart';
import '../widgets/overview_tab.dart';
import '../widgets/plans_tab.dart';
import '../widgets/archive_tab.dart';

class SubscriptionScreen extends GetView<SubscriptionController> {
  final bool isActive;

  const SubscriptionScreen({super.key, this.isActive = true});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                // ======================================================
                // HERO / BANNER
                // ======================================================
                SizedBox(
                  height: 275,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        'https://jpcsteel.co.in/static/images/steel_hero_2.jpg',
                        fit: BoxFit.cover,
                      ),

                      // Dark overlay
                      Container(color: Colors.black.withValues(alpha: 0.30)),

                      // Hero text
                      const Positioned.fill(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Subscription Services',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 32,
                                fontWeight: FontWeight.w700,
                                height: 1.2,
                              ),
                            ),
                            SizedBox(height: 10),
                            Text(
                              'Statistical and Analytical Reports for the India Steel Industry',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                                height: 1.3,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Space below banner for floating tabs
                const SizedBox(height: 10),
                Expanded(
                  child: Obx(() {
                    final tab = controller.selectedTab.value;

                    if (tab == 0) {
                      return const OverviewTab();
                    }

                    if (tab == 1) return const PlansTab();
                    return const ArchiveTab();
                  }),
                ),
              ],
            ),

            // ============================================================
            // FLOATING TABS
            // ============================================================
            Positioned(
              top: 250,
              left: 0,
              right: 0,
              child: Center(
                child: Obx(
                  () => TabRow(
                    selectedIndex: controller.selectedTab.value,
                    onTap: controller.selectTab,
                  ),
                ),
              ),
            ),
            // ============================================================
            // LOADING
            // ============================================================
            Obx(
              () => controller.isLoading.value && isActive
                  ? const Center(
                      child: CircularProgressIndicator(
                        color: AppColors.primaryDark,
                      ),
                    )
                  : const SizedBox.shrink(),
            ),
          ],
        ),
      ),
    );
  }
}
