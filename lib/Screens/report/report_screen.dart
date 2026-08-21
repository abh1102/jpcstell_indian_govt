import 'package:flutter/material.dart';
import 'package:jpcstell/Screens/report/widgets/reportcard.dart';

import 'package:get/get.dart';

import 'report_controller.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  late final ReportController controller;
  bool _firstBuild = true;

  @override
  void initState() {
    super.initState();
    controller = Get.find<ReportController>();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Re-check download status when the screen becomes visible again.
    // This catches deletions made in Saved Reports.
    if (_firstBuild) {
      _firstBuild = false;
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        controller.refreshDownloadedStatus();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F8FC),
      body: SafeArea(
        child: Column(
          children: [
            Obx(() => controller.isSearchActive.value
                ? _buildSearchHeader()
                : _buildNormalHeader()),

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
  // NORMAL HEADER
  // ==========================================================

  Widget _buildNormalHeader() {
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
            onTap: () => Get.back(),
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

          // TITLE
          const Expanded(
            child: Center(
              child: Text(
                'Reports & Publications',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          // SEARCH BUTTON
          GestureDetector(
            onTap: () => controller.toggleSearch(),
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
  // SEARCH HEADER (replaces the normal header)
  // ==========================================================

  Widget _buildSearchHeader() {
    return Container(
      height: 78,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        color: Color(0xFF073B82),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Row(
        children: [
          // BACK / CLOSE SEARCH
          GestureDetector(
            onTap: () => controller.closeSearch(),
            child: const SizedBox(
              width: 40,
              height: 50,
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: Colors.white,
                size: 24,
              ),
            ),
          ),

          // SEARCH TEXT FIELD
          Expanded(
            child: TextField(
              controller: controller.searchController,
              autofocus: true,
              onChanged: controller.updateSearch,
              style: const TextStyle(
                fontSize: 16,
                color: Colors.white,
              ),
              cursorColor: Colors.white,
              decoration: InputDecoration(
                hintText: 'Search reports…',
                hintStyle: TextStyle(
                  color: Colors.white.withValues(alpha: 0.6),
                  fontSize: 16,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 16,
                ),
              ),
            ),
          ),

          // CLEAR BUTTON
          Obx(() => controller.searchQuery.value.isNotEmpty
              ? GestureDetector(
                  onTap: () {
                    controller.searchController.clear();
                    controller.updateSearch('');
                  },
                  child: const SizedBox(
                    width: 40,
                    height: 50,
                    child: Icon(
                      Icons.close_rounded,
                      color: Colors.white,
                      size: 24,
                    ),
                  ),
                )
              : const SizedBox.shrink()),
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
                                  .withValues(alpha: 0.25),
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
    // Show loading indicator
    if (controller.isLoading.value) {
      return const Center(
        child: CircularProgressIndicator(
          color: Color(0xFF073B82),
        ),
      );
    }

    final reports = controller.filteredReports;

    if (reports.isEmpty) {
      // Wrap empty state in RefreshIndicator so pull-to-refresh still works
      return RefreshIndicator(
        onRefresh: () => controller.refreshReports(),
        color: const Color(0xFF073B82),
        child: ListView(
          children: const [
            SizedBox(height: 120),
            Center(
              child: Text(
                'No reports available',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      );
    }

    return RefreshIndicator(
      onRefresh: () => controller.refreshReports(),
      color: const Color(0xFF073B82),
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(
          12,
          0,
          12,
          20,
        ),
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: reports.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final report = reports[index];
          final reportUrl = report.fileUrl;

          return Obx(
            () {
              final isDownloading =
                  controller.downloadingUrl.value == reportUrl;
              final progress = isDownloading
                  ? controller.downloadProgress.value
                  : 0.0;
              final isDownloaded = reportUrl != null &&
                  reportUrl.isNotEmpty &&
                  controller.downloadedUrls.contains(reportUrl);

              return ReportCard(
                report: report,
                isDownloading: isDownloading,
                downloadProgress: progress,
                isDownloaded: isDownloaded,
                onDownload: () {
                  controller.downloadReport(report);
                },
              );
            },
          );
        },
      ),
    );
  }
}
