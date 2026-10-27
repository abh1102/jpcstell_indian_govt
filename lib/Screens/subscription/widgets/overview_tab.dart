import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controller/subscription_controller.dart';

class OverviewTab extends StatelessWidget {
  const OverviewTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubscriptionController>();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 55, 24, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 1650,
          ),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(
              48,
              48,
              48,
              45,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.07),
                  blurRadius: 20,
                  offset: const Offset(0, 5),
                ),
              ],
            ),              child: Column(
                children: [
                  // ======================================================
                  // DESCRIPTION
                  // ======================================================
                  const Text(
                    'Comprehensive statistical and analytical Report for the steel industry',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color(0xFF5F6368),
                      fontSize: 20,
                      fontWeight: FontWeight.w500,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // ======================================================
                  // FEATURES
                  // ======================================================
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final isMobile = constraints.maxWidth < 750;

                      if (isMobile) {
                        return const Column(
                          children: [
                            OverviewFeatureCard(
                              icon: Icons.language,
                              title: 'Web-Based Access',
                              description:
                                  'Access all reports securely via the JPC website using User-ID and Password.',
                            ),
                            SizedBox(height: 16),
                            OverviewFeatureCard(
                              icon: Icons.description_outlined,
                              title: 'Multiple Formats',
                              description:
                                  'Reports available in both printed and soft copy formats.',
                            ),
                            SizedBox(height: 16),
                            OverviewFeatureCard(
                              icon: Icons.access_time,
                              title: 'Timely Updates',
                              description:
                                  'Monthly, fortnightly, and annual updates delivered on schedule.',
                            ),
                            SizedBox(height: 16),
                            OverviewFeatureCard(
                              icon: Icons.pie_chart_outline,
                              title: 'Data Support',
                              description:
                                  'Comprehensive trade data, pricing trends & performance metrics.',
                            ),
                            OverviewFeatureCard(
                              icon: Icons.pie_chart_outline,
                              title: 'Feature',
                              description:
                              'Comprehensive trade data, pricing trends & performance metrics.',
                            ),
                          ],
                        );
                      }

                      return const Column(
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: OverviewFeatureCard(
                                  icon: Icons.language,
                                  title: 'Web-Based Access',
                                  description:
                                      'Access all reports securely via the JPC website using User-ID and Password.',
                                ),
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                child: OverviewFeatureCard(
                                  icon: Icons.description_outlined,
                                  title: 'Multiple Formats',
                                  description:
                                      'Reports available in both printed and soft copy formats.',
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: 20),

                          Row(
                            children: [
                              Expanded(
                                child: OverviewFeatureCard(
                                  icon: Icons.access_time,
                                  title: 'Timely Updates',
                                  description:
                                      'Monthly, fortnightly, and annual updates delivered on schedule.',
                                ),
                              ),
                              SizedBox(width: 20),
                              Expanded(
                                child: OverviewFeatureCard(
                                  icon: Icons.pie_chart_outline,
                                  title: 'Data Support',
                                  description:
                                      'Comprehensive trade data, pricing trends & performance metrics.',
                                ),
                              ),
                            ],
                          ),
                        ],
                      );
                    },
                  ),

                  // ======================================================
                  // FEATURE LIST
                  // ======================================================
                  Obx(() {
                    final features = controller.subscriptionFeatures;

                    if (features.isEmpty) {
                      return const SizedBox.shrink();
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.fromLTRB(16, 12, 16, 8),
                          child: Text(
                            'Subscription Features',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textLight,
                            ),
                          ),
                        ),

                        ...features.map(
                          (feature) => Padding(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Icon(
                                  Icons.check_circle,
                                  size: 17,
                                  color: Colors.green,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    feature,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w500,
                                      color: Color(0xFF1A2536),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  }),

                  const SizedBox(height: 8),
                ],
              ),
          ),
        ),
      ),
    );
  }
}

class OverviewFeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const OverviewFeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(
        minHeight: 120,
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 16,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: const Color(0xFFF0F0F0),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Icon
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0xFFFF7A2F),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              color: Colors.white,
              size: 24,
            ),
          ),

          const SizedBox(width: 14),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF292D32),
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF61656A),
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.4,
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
