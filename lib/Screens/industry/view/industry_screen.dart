import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/industry_controller.dart';
import '../widgets/industry_sector_card.dart';

class IndustryScreen extends GetView<IndustryController> {
  const IndustryScreen({super.key});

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
          'Industry Overview',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        // actions: [
        //   IconButton(
        //     onPressed: () {},
        //     icon: const Icon(
        //       Icons.calendar_month_outlined,
        //       color: Colors.white,
        //       size: 20,
        //     ),
        //   ),
        // ],
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(8, 8, 8, 20),
          child: Column(
            children: [

              // ====================================================
              // SUMMARY CARD
              // ====================================================
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF064E8C),
                      Color(0xFF0D5CFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [

                          Text(
                            controller.summaryLabel,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFFBBD3F5),
                            ),
                          ),

                          const SizedBox(height: 6),

                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [

                              Text(
                                controller.summaryValue,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),

                              const SizedBox(width: 6),

                              Padding(
                                padding: const EdgeInsets.only(bottom: 4),
                                child: Text(
                                  controller.summaryUnit,
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: Color(0xFFBBD3F5),
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 8),

                          Row(
                            children: [
                              const Icon(
                                Icons.arrow_upward_rounded,
                                size: 13,
                                color: Color(0xFF6FE3A1),
                              ),

                              const SizedBox(width: 3),

                              Text(
                                '${controller.summaryChange} vs last month',
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF6FE3A1),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withValues(alpha: 0.15),
                      ),
                      child: const Icon(
                        Icons.factory_outlined,
                        size: 26,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              // ====================================================
              // SECTION HEADER
              // ====================================================
              const Row(
                children: [
                  Text(
                    'Sector-wise Production',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF252B33),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // ====================================================
              // SECTOR GRID
              // ====================================================
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.sectors.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  mainAxisExtent: 142,
                ),
                itemBuilder: (context, index) {
                  return IndustrySectorCard(
                    sector: controller.sectors[index],
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
