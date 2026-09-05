import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/config/api_config.dart';
import '../../../core/constants/app_colors.dart';

class SubscriptionController extends GetxController {
  final String url = ApiConfig.stagingUrl;

  final selectedTab = 0.obs;
  final isLoading = false.obs;

  void selectTab(int index) {
    selectedTab.value = index;
  }

  void showUpgradeDialogFor(Plan plan) {
    final isBasic = plan == Plan.basic;

    Get.dialog(
      AlertDialog(
        backgroundColor: Colors.white,
        elevation: 12,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        titlePadding: const EdgeInsets.fromLTRB(24, 24, 24, 8),
        contentPadding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
        actionsPadding: const EdgeInsets.fromLTRB(16, 4, 16, 16),

        // ============================================================
        // TITLE
        // ============================================================
        title: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    AppColors.primaryDark,
                    Color(0xFF397FEA),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primaryDark.withValues(alpha: 0.20),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(
                isBasic
                    ? Icons.business_outlined
                    : Icons.workspace_premium_outlined,
                color: Colors.white,
                size: 24,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                '${isBasic ? 'Basic' : 'Premium'} Plan',
                style: const TextStyle(
                  color: Color(0xFF252A30),
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),

        // ============================================================
        // CONTENT — ONLY ONE TEXT
        // ============================================================
        content: const Text(
          'Open the live upgrade page in your browser?',
          style: TextStyle(
            color: Color(0xFF5F6368),
            fontSize: 15,
            fontWeight: FontWeight.w400,
            height: 1.5,
          ),
        ),

        // ============================================================
        // ACTIONS
        // ============================================================
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            style: TextButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 18,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF6B7280),
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(width: 4),

          ElevatedButton(
            onPressed: () {
              Get.back();
              _launchUpgradeUrl(plan);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryDark,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.open_in_new_rounded,
                  size: 17,
                ),
                SizedBox(width: 7),
                Text(
                  'Open Link',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Future<void> _launchUpgradeUrl(Plan plan) async {
    final uri = Uri.parse(ApiConfig.stagingUrl);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        debugPrint('❌ Could not launch URL: $uri');
      }
    } catch (e) {
      debugPrint('❌ URL launch error: $e');
    }
  }

  String _planUpgradeUrl(Plan plan) {
    final base = ApiConfig.baseUrl.trim().replaceFirst(RegExp(r'/+$'), '');
    final relative = plan == Plan.basic ? 'subscription/basic/' : 'subscription/premium/';
    return '$base$relative';
  }
}

enum Plan { basic, premium }
