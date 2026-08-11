import 'package:flutter/material.dart';
import 'package:jpcstell/Screens/report/widgets/reportcard.dart';

import '../../widgets/empty_placeholder.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'report_controller.dart';

class ReportScreen extends GetView<ReportController> {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),

            const SizedBox(height: 10),

            _buildCategoryTabs(),

            const SizedBox(height: 10),

            Expanded(
              child: Obx(
                    () => _buildReportList(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================================
  // HEADER
  // ==========================================================

  Widget _buildHeader() {
    return Container(
      height: 78,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: const BoxDecoration(
        color: Color(0xFF073B82),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Row(
        children: [
          // BACK BUTTON

          GestureDetector(
            onTap: () {
              Get.back();
            },
            child: const SizedBox(
              width: 45,
              height: 50,
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),

          Expanded(
            child: Center(
              child: Text(
                'Reports & Publications',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // SEARCH BUTTON

          GestureDetector(
            onTap: () {
              // TODO: Search
            },
            child: const SizedBox(
              width: 45,
              height: 50,
              child: Icon(
                Icons.search_rounded,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // CATEGORY TABS
  // ==========================================================

  Widget _buildCategoryTabs() {
    return SizedBox(
      height: 58,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 7,
        ),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: controller.categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 4),
        itemBuilder: (context, index) {
          final category = controller.categories[index];

          return Obx(
                () {
              final isSelected =
                  controller.selectedCategory.value == category;

              return GestureDetector(
                onTap: () {
                  controller.selectCategory(category);
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOut,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? const Color(0xFF69A8FF)
                        : Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? const Color(0xFF69A8FF)
                          : const Color(0xFFE2E7EF),
                    ),
                    boxShadow: isSelected
                        ? [
                      BoxShadow(
                        color: const Color(0xFF69A8FF)
                            .withOpacity(0.25),
                        blurRadius: 7,
                        offset: const Offset(0, 2),
                      ),
                    ]
                        : null,
                  ),
                  child: Center(
                    child: Text(
                      category,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF39414D),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  // ==========================================================
  // REPORT LIST
  // ==========================================================

  Widget _buildReportList() {
    final reports = controller.filteredReports;

    if (reports.isEmpty) {
      return const Center(
        child: Text(
          'No reports available',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 15,
          ),
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.fromLTRB(
        12,
        0,
        12,
        20,
      ),
      physics: const BouncingScrollPhysics(),
      itemCount: reports.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        return ReportCard(
          report: reports[index],
          onDownload: () {
            controller.downloadReport(
              reports[index],
            );
          },
        );
      },
    );
  }
}