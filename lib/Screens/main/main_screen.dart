import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../home/view/home_screen.dart';
import '../industry/view/industry_screen.dart';
import '../price/view/price_screen.dart';
import '../report/report_screen.dart';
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
          children: const [
            IndustryScreen(), // 0
            PriceScreen(),    // 1
            HomeScreen(),     // 2
            ReportScreen(),   // 3
            SupportScreen(),  // 4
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