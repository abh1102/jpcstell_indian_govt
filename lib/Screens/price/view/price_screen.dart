import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/price_controller.dart';
import '../widgets/city_price_row.dart';
import '../widgets/dropdown_box.dart';
import '../widgets/price_chart_painter.dart';

class PriceScreen extends GetView<PriceController> {
  const PriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Market Retail Price',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        // actions: [
        //   IconButton(
        //     onPressed: () {},
        //     icon: const Icon(
        //       Icons.notifications_none_rounded,
        //       color: Colors.white,
        //       size: 20,
        //     ),
        //   ),
        //
        //   IconButton(
        //     onPressed: () {},
        //     icon: const Icon(
        //       Icons.filter_list_rounded,
        //       color: Colors.white,
        //       size: 20,
        //     ),
        //   ),
        //
        //   const SizedBox(width: 3),
        // ],
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              // ====================================================
              // BLUE HEADER AREA
              // ====================================================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 14),
                decoration: const BoxDecoration(
                  color: Color(0xFF064E8C),
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(18),
                    bottomRight: Radius.circular(18),
                  ),
                ),
                child: Row(
                  children: [

                    // TMT DROPDOWN
                    Expanded(
                      child: Obx(
                        () => DropdownBox(
                          value: controller.selectedProduct.value,
                          items: controller.productOptions,
                          onChanged: controller.selectProduct,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    // CITY DROPDOWN
                    Expanded(
                      child: Obx(
                        () => DropdownBox(
                          value: controller.selectedCity.value,
                          items: controller.cityOptions,
                          onChanged: controller.selectCity,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // ====================================================
              // PRICE CARD
              // ====================================================
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 0),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(10, 10, 10, 8),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(7),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      // DATE + LABEL
                      const Row(
                        children: [
                          Text(
                            '10 Jun 2025',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF7D858F),
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          Spacer(),

                          Text(
                            'Price (₹/MT)',
                            style: TextStyle(
                              fontSize: 10,
                              color: Color(0xFF7D858F),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 3),

                      // PRICE
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [

                          const Text(
                            '₹ 56,500',
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w800,
                              color: Color(0xFF202A39),
                            ),
                          ),

                          const SizedBox(width: 8),

                          const Icon(
                            Icons.arrow_upward_rounded,
                            color: Color(0xFF18A957),
                            size: 16,
                          ),

                          const SizedBox(width: 2),

                          const Text(
                            '200',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: Color(0xFF18A957),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 1),

                      const Text(
                        'Updated on 10 Jun 2025',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8B929B),
                        ),
                      ),

                      const SizedBox(height: 10),

                      // ==============================================
                      // PERIOD SELECTOR
                      // ==============================================
                      Row(
                        children: List.generate(
                          controller.periods.length,
                          (index) {
                            return Obx(
                              () {
                                final selected =
                                    controller.selectedPeriod.value == index;

                                return Expanded(
                                  child: Padding(
                                    padding: EdgeInsets.only(
                                      right: index ==
                                              controller.periods.length - 1
                                          ? 0
                                          : 5,
                                    ),
                                    child: GestureDetector(
                                      onTap: () =>
                                          controller.selectPeriod(index),
                                      child: AnimatedContainer(
                                        duration: const Duration(
                                          milliseconds: 200,
                                        ),
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: selected
                                              ? const Color(0xFF0D5CFF)
                                              : const Color(0xFFF5F7FA),
                                          borderRadius:
                                              BorderRadius.circular(7),
                                        ),
                                        child: Center(
                                          child: Text(
                                            controller.periods[index],
                                            style: TextStyle(
                                              fontSize: 10,
                                              fontWeight: FontWeight.w700,
                                              color: selected
                                                  ? Colors.white
                                                  : const Color(0xFF65707D),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 7),

                      // ==============================================
                      // CHART
                      // ==============================================
                      SizedBox(
                        height: 150,
                        width: double.infinity,
                        child: CustomPaint(
                          painter: PriceChartPainter(
                            data: controller.chartData,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // ====================================================
              // OTHER CITIES
              // ====================================================
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 20),
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(7),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: Column(
                    children: [

                      // HEADER
                      Padding(
                        padding: const EdgeInsets.fromLTRB(10, 10, 10, 7),
                        child: Row(
                          children: [
                            const Text(
                              'Other Cities (₹/MT)',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF303840),
                              ),
                            ),

                            const Spacer(),

                            GestureDetector(
                              onTap: () {},
                              child: const Text(
                                'View All',
                                style: TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF0D5CFF),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const Divider(
                        height: 1,
                        thickness: 0.5,
                        color: Color(0xFFE7EBF0),
                      ),

                      for (final city in controller.otherCities)
                        CityPriceRow(data: city),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
