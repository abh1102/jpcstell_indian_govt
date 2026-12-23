import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../../main/main_controller.dart';
import '../../report/widgets/reportcard.dart';
import '../controller/home_controller.dart';
import '../model/key_indicator.dart';
import '../model/latest_news.dart';
import '../widgets/latesnew_webview.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,
      body: SafeArea(
        child: Column(
          children: [
            // Fixed app bar
            _buildHeader(),

            // Scrollable content
            Expanded(
              child: RefreshIndicator(
                onRefresh: () => controller.refreshData(),
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 16),

                      _buildKeyIndicators(context),

                      const SizedBox(height: 20),

                      _buildLatestReport(),

                      const SizedBox(height: 20),

                      _buildLatestNews(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      color: AppColors.primaryDark,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${StorageService().displayName}',
                  style: const TextStyle(
                    color: AppColors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Welcome to JPC Steel',
                  style: TextStyle(color: AppColors.white, fontSize: 13),
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.notification);
            },
            icon: const Icon(
              Icons.notifications_none,
              color: AppColors.white,
              size: 23,
            ),
          ),

          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.profile);
            },
            icon: const Icon(Icons.menu, color: AppColors.white, size: 23),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // KEY INDICATORS
  // ============================================================

  Widget _buildKeyIndicators(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Expanded(
                child: Text(
                  'Key Indicators',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                    color: Color(0xFF20242A),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.keyIndicatorsAll),
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Obx(() {
            if (controller.isLoadingIndicators.value) {
              return const SizedBox(
                height: 100,
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryDark,
                  ),
                ),
              );
            }

            if (controller.indicators.isEmpty) {
              return const SizedBox(
                height: 100,
                child: Center(child: Text('No key indicators available')),
              );
            }

            return SizedBox(
              height: 142,
              child: _autoScrollListener(
                onPause: controller.pauseIndicatorsAutoScroll,
                onResume: controller.resumeIndicatorsAutoScroll,
                child: ListView.separated(
                  controller: controller.indicatorsScrollController,
                  scrollDirection: Axis.horizontal,
                  itemCount: controller.indicators.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (_, index) => SizedBox(
                    width: 180,
                    child: _indicatorCard(controller.indicators[index]),
                  ),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _indicatorCard(KeyIndicator indicator) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          if (indicator.iconUrl.isNotEmpty)
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: Image.network(
                indicator.iconUrl,
                width: 40,
                height: 40,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    color: AppColors.dividerLogin,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(
                    Icons.show_chart,
                    color: AppColors.primaryDark,
                    size: 14,
                  ),
                ),
              ),
            ),

          const SizedBox(height: 4),

          // Title
          Text(
            indicator.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),

          const Spacer(),

          // Value
          Text(
            indicator.displayValue,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Color(0xFF20242A),
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 2),

          // Subtitle
          Text(
            indicator.subTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 9, color: AppColors.textTimestamp),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // LATEST REPORT
  // ============================================================

  Widget _buildLatestReport() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text(
                'Latest Report',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF20242A),
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () => Get.find<MainController>().changeTab(3),
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Obx(() {
            if (controller.isLoadingReports.value) {
              return const SizedBox(
                height: 118,
                child: Center(
                  child: CircularProgressIndicator(
                    color: AppColors.primaryDark,
                  ),
                ),
              );
            }

            if (controller.reportLoadError.value != null) {
              return Column(
                children: [
                  Text(
                    controller.reportLoadError.value!,
                    textAlign: TextAlign.center,
                  ),
                  TextButton(
                    onPressed: controller.fetchReports,
                    child: const Text('Retry'),
                  ),
                ],
              );
            }

            if (controller.reports.isEmpty) {
              return const SizedBox(
                height: 118,
                child: Center(
                  child: Text(
                    'No latest report available',
                    style: TextStyle(
                      color: AppColors.iconDisabled,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }

            // Show 1st report coming from report API
            final report = controller.reports.first;
            final reportUrl = report.fileUrl;

            final isDownloading =
                controller.downloadingReportUrl.value == reportUrl;
            final progress = isDownloading
                ? controller.downloadProgress.value
                : 0.0;
            final isDownloaded =
                reportUrl != null &&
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
          }),
        ),
      ],
    );
  }

  // ============================================================
  // LATEST NEWS
  // ============================================================

  Widget _buildLatestNews() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text(
                'Updates',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF20242A),
                ),
              ),

              const Spacer(),

              GestureDetector(
                onTap: () => Get.toNamed(AppRoutes.latestNewsAll),
                child: const Text(
                  'View All',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        Obx(() {
          if (controller.isLoadingNews.value) {
            return const SizedBox(
              height: 120,
              child: Center(
                child: CircularProgressIndicator(color: AppColors.primaryDark),
              ),
            );
          }

          if (controller.latestNews.isEmpty) {
            return const SizedBox(
              height: 120,
              child: Center(
                child: Text(
                  'No latest news available',
                  style: TextStyle(color: AppColors.iconDisabled, fontSize: 13),
                ),
              ),
            );
          }

          return SizedBox(
            height: _newsViewportHeight(controller.latestNews.length),
            child: _autoScrollListener(
              onPause: controller.pauseNewsAutoScroll,
              onResume: controller.resumeNewsAutoScroll,
              child: ListView.separated(
                controller: controller.newsScrollController,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: controller.latestNews.length,
                separatorBuilder: (_, _) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      final news = controller.latestNews[index];

                      if (news.url.isNotEmpty) {
                        Get.to(
                          () => LatestNewsWebView(
                            title: news.title,
                            url: news.url,
                          ),
                        );
                      }
                    },
                    child: _newsCard(controller.latestNews[index]),
                  );
                },
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildNewsImage(LatestNews news) {
    final image = news.image;
    final isNetwork = image.startsWith('http');

    return ClipRRect(
      borderRadius: BorderRadius.circular(7),
      child: SizedBox(
        width: 100,
        height: 84,
        child: isNetwork
            ? Image.network(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _newsImageFallback(),
              )
            : Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => _newsImageFallback(),
              ),
      ),
    );
  }

  Widget _newsImageFallback() {
    return Container(
      color: AppColors.dividerLogin,
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: AppColors.iconDisabled,
      ),
    );
  }

  // ============================================================
  // AUTO SCROLL HELPERS
  // ============================================================

  /// Keeps a horizontal auto-scrolling list paused while the user drags it.
  Widget _autoScrollListener({
    required VoidCallback onPause,
    required VoidCallback onResume,
    required Widget child,
  }) {
    return NotificationListener<ScrollNotification>(
      onNotification: (notification) {
        if (notification is ScrollStartNotification &&
            notification.dragDetails != null) {
          onPause();
        } else if (notification is ScrollEndNotification) {
          onResume();
        }

        return false;
      },
      child: child,
    );
  }

  /// Height of the Latest News viewport: shows up to 3 cards at a time so the
  /// list can auto scroll downwards (and be dragged) inside the page.
  double _newsViewportHeight(int itemCount) {
    const cardHeight = 110.0;
    const gap = 10.0;
    const maxVisibleCards = 3;

    final visibleCards = itemCount.clamp(0, maxVisibleCards);

    if (visibleCards == 0) {
      return 120;
    }

    return visibleCards * (cardHeight + gap) - gap;
  }

  Widget _newsCard(LatestNews news) {
    return Container(
      height: 110,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.dividerLogin),
      ),
      child: Row(
        children: [
          // TEXT
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  news.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    height: 1.25,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF20242A),
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  news.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    height: 1.3,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  news.date,
                  style: const TextStyle(
                    fontSize: 10,
                    color: AppColors.textTimestamp,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
