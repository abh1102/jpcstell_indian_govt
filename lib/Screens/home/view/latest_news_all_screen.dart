import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controller/home_controller.dart';
import '../model/latest_news.dart';
import '../widgets/latesnew_webview.dart';

class LatestNewsAllScreen extends GetView<HomeController> {
  const LatestNewsAllScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: false,
        title: const Text(
          'Latest News',
          style: TextStyle(
            fontSize: 19,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => controller.fetchLatestNews(),
          color: AppColors.primaryDark,
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),

                Text(
                  'All Latest News',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 16),

              Obx(() {
                if (controller.isLoadingNews.value) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: CircularProgressIndicator(
                        color: AppColors.primaryDark,
                      ),
                    ),
                  );
                }

                if (controller.latestNews.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: Text(
                        'No latest news available',
                        style: TextStyle(
                          color: AppColors.iconDisabled,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  );
                }

                return Column(
                  children: List.generate(
                    controller.latestNews.length,
                        (index) {
                      final news = controller.latestNews[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: GestureDetector(
                          onTap: () {
                            if (news.url.isNotEmpty) {
                              Get.to(
                                    () => LatestNewsWebView(
                                  title: news.title,
                                  url: news.url,
                                ),
                              );
                            }
                          },
                          child: _newsCard(news),
                        ),
                      );
                    },
                  ),
                );;
              }),
            ],
          ),
          ),
        ),
      ),
    );
  }

  Widget _buildNewsImage(LatestNews news) {
    final image = news.image;
    final isNetwork = image.startsWith('http');

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: SizedBox(
        width: 110,
        height: 100,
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

  Widget _newsCard(LatestNews news) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.dividerLogin),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // IMAGE
          _buildNewsImage(news),

          const SizedBox(width: 12),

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
                    fontSize: 14,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF20242A),
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  news.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.35,
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  news.date,
                  style: const TextStyle(
                    fontSize: 11,
                    color: AppColors.textTimestamp,
                    fontWeight: FontWeight.w500,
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
