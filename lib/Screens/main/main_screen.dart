import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../home/view/home_screen.dart';
// import '../industry/view/industry_screen.dart';
import '../profile/view/profile_menu_screen.dart';
import '../report/report_screen.dart';
import '../subscription/view/subscription_screen.dart';
import '../support/view/support_screen.dart';
import 'main_controller.dart';
import 'widgets/main_bottom_bar.dart';

class MainScreen extends GetView<MainController> {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFF),

      body: Obx(
            () => IndexedStack(
          index: controller.currentIndex.value,
          children: [
            // const IndustryScreen(),      // 0
            const ProfileMenuScreen(),   // 0
            SubscriptionScreen(         // 1
              isActive: controller.currentIndex.value == 1,
            ),
            const HomeScreen(),          // 2
            const ReportScreen(),        // 3
            const SupportScreen(),       // 4
          ],
        ),
      ),

      bottomNavigationBar: Obx(
            () => MainBottomBar(
          currentIndex: controller.currentIndex.value,
          onTap: controller.changeTab,
        ),
      ),
    );
  }
}