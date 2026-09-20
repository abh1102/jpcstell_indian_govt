import 'package:flutter/material.dart';
import 'package:jpcstell/Screens/report/widgets/reportcard.dart';

import 'package:get/get.dart';

import '../../core/constants/app_colors.dart';
import '../../Screens/main/main_controller.dart';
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
      backgroundColor: AppColors.bgReport,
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
        color: AppColors.reportBlue,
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
              // Report screen is part of IndexedStack, so navigate to home tab
              Get.find<MainController>().changeTab(2);
            },
            child: const SizedBox(
              width: 45,
              height: 50,
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.white,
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
                  color: AppColors.white,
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
                color: AppColors.white,
                size: 28,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ==========================================================
  // SEARCH HEADER
  // ==========================================================

  Widget _buildSearchHeader() {
    return Container(
      height: 78,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: const BoxDecoration(
        color: AppColors.reportBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(18),
          bottomRight: Radius.circular(18),
        ),
      ),
      child: Row(
        children: [
          // BACK / CLOSE SEARCH
          GestureDetector(
            // onTap: () {
              // controller.closeSearch();
              // Report screen is part of IndexedStack, so navigate to home tab
              onTap: () {
                Get.find<MainController>().changeTab(2);
              },

            child: const SizedBox(
              width: 40,
              height: 50,
              child: Icon(
                Icons.arrow_back_ios_new_rounded,
                color: AppColors.white,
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
                color: Colors.black
              ),
              cursorColor:Colors.black,
              decoration: InputDecoration(
                hintText: 'Search reports…',
                hintStyle: TextStyle(
                  color: Colors.black.withValues(alpha: 0.6),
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
                      color: AppColors.white,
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
                        ? AppColors.progressActive
                        : AppColors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isSelected
                          ? AppColors.progressActive
                          : AppColors.progressTrack,
                    ),
                    boxShadow: isSelected
                        ? [
                            BoxShadow(
                              color: AppColors.progressActive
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
                            ? AppColors.white
                            : AppColors.tabInactive,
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
    if (controller.isLoading.value) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppColors.reportBlue,
        ),
      );
    }

    final reports = controller.filteredReports;

    if (reports.isEmpty) {
      return RefreshIndicator(
        onRefresh: () => controller.refreshReports(),
        color: AppColors.reportBlue,
        child: ListView(
          children: const [
            SizedBox(height: 120),
            Center(
              child: Text(
                'No reports available',
                style: TextStyle(
                  color: AppColors.iconDisabled,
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
      color: AppColors.reportBlue,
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
