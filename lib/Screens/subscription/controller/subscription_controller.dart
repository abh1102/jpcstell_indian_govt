import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/config/api_config.dart';
import '../../../app/services/profile_service.dart';
import '../../../app/services/storage_service.dart';
import '../../../core/constants/app_colors.dart';
import '../model/subscription_plan.dart';
import '../services/subscription_service.dart';

class SubscriptionController extends GetxController {
  final String url = ApiConfig.stagingUrl;
  final SubscriptionService _service = SubscriptionService();
  final ProfileService _profileService = ProfileService();

  // ── UI State ────────────────────────────────────────────────
  final selectedTab = 0.obs;
  final isLoading = false.obs;

  // ── Plan Data (reactive) ────────────────────────────────────
  final yearlyPlans = <SubscriptionPlan>[].obs;
  final standalonePlans = <SubscriptionPlan>[].obs;

  /// Features of the user's current subscription, shown under "Features"
  /// in the Overview tab. Loaded from the same profile API endpoint the
  /// Personal Info screen uses (`subscription.features`).
  final subscriptionFeatures = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchPlans();
    fetchSubscriptionFeatures();
  }

  /// Fetch the logged-in user's subscription features from the profile API.
  Future<void> fetchSubscriptionFeatures() async {
    try {
      final data = await _profileService.getProfile(
        userId: StorageService().userId,
      );

      final subscription = data['subscription'];

      if (subscription is! Map<String, dynamic>) {
        subscriptionFeatures.clear();
        return;
      }

      final features = subscription['features'];

      if (features is List) {
        subscriptionFeatures.assignAll(
          features.map((e) => e.toString()).toList(),
        );
      } else if (features is String) {
        subscriptionFeatures.assignAll(
          features
              .split(',')
              .map((e) => e.trim())
              .where((e) => e.isNotEmpty)
              .toList(),
        );
      } else {
        subscriptionFeatures.clear();
      }
    } catch (e) {
      debugPrint('❌ Error fetching subscription features: $e');
      subscriptionFeatures.clear();
    }
  }

  void selectTab(int index) {
    selectedTab.value = index;
  }

  /// Fetch both yearly and standalone plans from the API.
  /// Free plans (price = 0) are filtered out and not displayed.
  Future<void> fetchPlans() async {
    isLoading.value = true;
    try {
      // Fetch yearly (non-archived, non-standalone) plans
      final yearly = await _service.getActivePlans();
      // Filter out free plans (price = 0)
      yearlyPlans.assignAll(yearly.where((plan) => _isPaidPlan(plan)).toList());

      // Fetch standalone plans
      final standalone = await _service.getStandalonePlans();
      // Filter out free plans (price = 0)
      standalonePlans.assignAll(standalone.where((plan) => _isPaidPlan(plan)).toList());
    } catch (e) {
      debugPrint('❌ Error fetching subscription plans: $e');
    } finally {
      isLoading.value = false;
    }
  }

  /// Check if a plan is a paid plan (not free).
  /// A plan is considered free if its price is 0.
  bool _isPaidPlan(SubscriptionPlan plan) {
    final numPrice = double.tryParse(plan.price) ?? 0;
    return numPrice > 0;
  }

  /// Determine if a subscribe button should be enabled based on user role.
  ///
  /// Basic plan is disabled for admin, basic, and premium roles.
  /// Other plans are enabled for admin/basic, disabled for premium.
  bool isSubscribeEnabled(SubscriptionPlan plan) {
    final role = StorageService().role.toLowerCase().trim();
    final isBasicPlan = plan.title.toLowerCase().contains('basic');

    // For the Basic plan: disabled for admin, basic, premium
    if (isBasicPlan) {
      if (role == 'admin' || role == 'basic' || role == 'premium') {
        return false;
      }
      return true;
    }

    // For non-basic plans: enabled for admin/basic, disabled for premium
    if (role == 'premium') {
      return false;
    }

    return true;
  }

  void showUpgradeDialogFor(SubscriptionPlan plan) {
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
              child: const Icon(
                Icons.workspace_premium_outlined,
                color: Colors.white,
                size: 24,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Text(
                plan.title,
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
        // CONTENT
        // ============================================================
        content: Text(
          'Open the live upgrade page in your browser for ${plan.title}?',
          style: const TextStyle(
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

  Future<void> _launchUpgradeUrl(SubscriptionPlan plan) async {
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
}
