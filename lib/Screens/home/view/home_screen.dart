import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../routes/app_routes.dart';
import '../controller/home_controller.dart';
import '../model/key_indicator.dart';
import '../model/latest_news.dart';
import '../widgets/carousel.dart';

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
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
    );
  }

  // ============================================================
  // HEADER
  // ============================================================

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
      color: const Color(0xFF064E8C),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hello, ${StorageService().displayName}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 3),

                const Text(
                  'Welcome to JPC Steel',
                  style: TextStyle(
                    color: Colors.white,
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
              color: Colors.white,
              size: 23,
            ),
          ),

          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.profile);
            },
            icon: const Icon(
              Icons.menu,
              color: Colors.white,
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
                    color: Color(0xFF075AA5),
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
          height: 115,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: controller.indicators.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              return _indicatorCard(
                controller.indicators[index],
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _indicatorCard(KeyIndicator indicator) {
    return Container(
      width: 120,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFE5E9EF),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            indicator.title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 8),

          RichText(
            text: TextSpan(
              children: [
                TextSpan(
                  text: indicator.value,
                  style: const TextStyle(
                    color: Color(0xFF20242A),
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                TextSpan(
                  text: ' ${indicator.unit}',
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          Row(
            children: [
              Icon(
                indicator.isPositive
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                size: 12,
                color: indicator.isPositive
                    ? const Color(0xFF16A05D)
                    : Colors.red,
              ),

              const SizedBox(width: 2),

              Text(
                indicator.change,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: indicator.isPositive
                      ? const Color(0xFF16A05D)
                      : Colors.red,
                ),
              ),
            ],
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
                    color: Color(0xFF075AA5),
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 10),

        ListView.separated(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: controller.latestNews.length,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            return _newsCard(
              controller.latestNews[index],
            );
          },
        ),
      ],
    );
  }

  /// Renders the news thumbnail.
  ///
  /// Supports both network URLs and bundled assets, with a
  /// graceful fallback when the image can't be loaded.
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
      color: const Color(0xFFE7EAF0),
      child: const Icon(
        Icons.image_not_supported_outlined,
        color: Color(0xFF9AA3B2),
      ),
    );
  }

  Widget _newsCard(LatestNews news) {
    return Container(
      height: 110,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: const Color(0xFFE7EAF0),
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
                  style: TextStyle(
                    fontSize: 11,
                    height: 1.3,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  news.date,
                  style: TextStyle(
                    fontSize: 10,
                    color: Colors.grey.shade500,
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
