import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../core/constants/app_colors.dart';
import '../../../routes/app_routes.dart';
import '../controller/home_controller.dart';
import '../model/key_indicator.dart';
import '../model/latest_news.dart';
import '../widgets/carousel.dart';
import '../widgets/latesnew_webview.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,

      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => controller.refreshData(),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),

                const SizedBox(height: 12),

                const HomeCarousel(),

                const SizedBox(height: 20),

                _buildKeyIndicators(),

                const SizedBox(height: 20),

                _buildLatestNews(),

                const SizedBox(height: 20),
              ],
            ),
          ),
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
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 13,
                  ),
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
            icon: const Icon(
              Icons.menu,
              color: AppColors.white,
              size: 23,
            ),
          )
        ],
      ),
    );
  }

  // ============================================================
  // KEY INDICATORS
  // ============================================================

  Widget _buildKeyIndicators() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              const Text(
                'Key Indicators',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF20242A),
                ),
              ),

              const Spacer(),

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

        const SizedBox(height: 10),

        SizedBox(
          height: 130,
          child: Obx(() {
            if (controller.isLoadingIndicators.value) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryDark,
                ),
              );
            }

            if (controller.indicators.isEmpty) {
              return const Center(
                child: Text(
                  'No key indicators available',
                  style: TextStyle(
                    color: AppColors.iconDisabled,
                    fontSize: 13,
                  ),
                ),
              );
            }

            return _autoScrollListener(
              onPause: controller.pauseIndicatorsAutoScroll,
              onResume: controller.resumeIndicatorsAutoScroll,
              child: ListView.separated(
                controller: controller.indicatorsScrollController,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),

                // Makes list practically infinite
                itemCount: controller.indicators.length > 1
                    ? 1000000
                    : controller.indicators.length,

                separatorBuilder: (_, _) => const SizedBox(width: 10),

                itemBuilder: (context, index) {
                  // 0,1,2,3,4,0,1,2,3,4...
                  final actualIndex =
                      index % controller.indicators.length;

                  return _indicatorCard(
                    controller.indicators[actualIndex],
                  );
                },
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _indicatorCard(KeyIndicator indicator) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.divider,
        ),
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
                width: 28,
                height: 28,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: AppColors.dividerLogin,
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: const Icon(
                    Icons.show_chart,
                    color: AppColors.primaryDark,
                    size: 16,
                  ),
                ),
              ),
            ),

          const SizedBox(height: 6),

          // Title
          Text(
            indicator.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: AppColors.textSecondary,
              fontWeight: FontWeight.w500,
              height: 1.2,
            ),
          ),

          const Spacer(),

          // Value
          Text(
            indicator.displayValue,
            style: const TextStyle(
              color: Color(0xFF20242A),
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 2),

          // Subtitle
          Text(
            indicator.subTitle,
            style: const TextStyle(
              fontSize: 10,
              color: AppColors.textTimestamp,
            ),
          ),
        ],
      ),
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
                'Latest News',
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
                child: CircularProgressIndicator(
                  color: AppColors.primaryDark,
                ),
              ),
            );
          }

          if (controller.latestNews.isEmpty) {
            return const SizedBox(
              height: 120,
              child: Center(
                child: Text(
                  'No latest news available',
                  style: TextStyle(
                    color: AppColors.iconDisabled,
                    fontSize: 13,
                  ),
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
                    child: _newsCard(
                      controller.latestNews[index],
                    ),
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
        border: Border.all(
          color: AppColors.dividerLogin,
        ),
      ),
      child: Row(
        children: [
          // IMAGE
          _buildNewsImage(news),

          const SizedBox(width: 10),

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
