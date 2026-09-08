import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/subscription_controller.dart';
import '../model/subscription_plan.dart';

class PlansTab extends StatelessWidget {
  const PlansTab({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(24, 45, 24, 80),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Our Product and Packages',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF252A30),
              fontSize: 21,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 12),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: RichText(
              textAlign: TextAlign.center,
              text: const TextSpan(
                style: TextStyle(
                  color: Color(0xFF252A30),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
                children: [
                  TextSpan(
                    text:
                        'JPC offers various product and packages. For subscription related queries contact: ',
                  ),
                  TextSpan(
                    text: 'subscription@jpcsteel.in',
                    style: TextStyle(
                      color: Color(0xFF1677FF),
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 52),

          // ==========================================================
          // YEARLY PLANS (from API)
          // ==========================================================
          _YearlyPlansSection(),

          // ==========================================================
          // STANDALONE PLANS (from API)
          // ==========================================================
          const SizedBox(height: 25),

          _StandalonePlansSection(),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

// =====================================================================
// YEARLY PLANS SECTION
// =====================================================================

class _YearlyPlansSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubscriptionController>();

    return Obx(() {
      final plans = controller.yearlyPlans;

      if (controller.isLoading.value) {
        return const SizedBox(
          height: 200,
          child: Center(child: CircularProgressIndicator()),
        );
      }

      if (plans.isEmpty) {
        return const SizedBox(
          height: 200,
          child: Center(
            child: Text(
              'No plans available at the moment.',
              style: TextStyle(color: Color(0xFF6B7280), fontSize: 16),
            ),
          ),
        );
      }

      return LayoutBuilder(
        builder: (context, constraints) {
          final isMobile = constraints.maxWidth < 800;

          if (isMobile) {
            return Column(
              children: List.generate(plans.length, (index) {
                final plan = plans[index];
                return Padding(
                  padding: EdgeInsets.only(
                    bottom: index < plans.length - 1 ? 24 : 0,
                  ),
                  child: ProductPlanCard(
                    title: plan.title,
                    subtitle: plan.subtitle.isNotEmpty
                        ? '${plan.subtitle} ${plan.planType}'
                        : plan.planType,
                    price: plan.formattedPrice,
                    features: plan.featuresList,
                    isBasic: index == 0,
                    isSubscribeEnabled: controller.isSubscribeEnabled(plan),
                    onSubscribe: () {
                      if (controller.isSubscribeEnabled(plan)) {
                        controller.showUpgradeDialogFor(plan);
                      }
                    },
                  ),
                );
              }),
            );
          }

          return Wrap(
            spacing: 28,
            runSpacing: 24,
            children: List.generate(plans.length, (index) {
              final plan = plans[index];
              final cardWidth =
                  (constraints.maxWidth - 28 * (plans.length - 1)) /
                      plans.length;
              return SizedBox(
                width: cardWidth,
                child: ProductPlanCard(
                  title: plan.title,
                  subtitle: plan.subtitle.isNotEmpty
                      ? '${plan.subtitle} ${plan.planType}'
                      : plan.planType,
                  price: plan.formattedPrice,
                  features: plan.featuresList,
                  isBasic: index == 0,
                  isSubscribeEnabled: controller.isSubscribeEnabled(plan),
                  onSubscribe: () {
                    if (controller.isSubscribeEnabled(plan)) {
                      controller.showUpgradeDialogFor(plan);
                    }
                  },
                ),
              );
            }),
          );
        },
      );
    });
  }
}

// =====================================================================
// STANDALONE PLANS SECTION
// =====================================================================

class _StandalonePlansSection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubscriptionController>();

    return Obx(() {
      final plans = controller.standalonePlans;

      if (controller.isLoading.value) {
        return const SizedBox.shrink();
      }

      if (plans.isEmpty) {
        return const SizedBox(
          height: 120,
          child: Center(
            child: Text(
              'No standalone plans available.',
              style: TextStyle(color: Color(0xFF6B7280), fontSize: 16),
            ),
          ),
        );
      }

      return Column(
        children: [
          const Text(
            'Standalone Subscription',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF252A30),
              fontSize: 21,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            'Choose standalone access for specific report requirements.',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Color(0xFF5D6166),
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 48),
          LayoutBuilder(
            builder: (context, constraints) {
              final isMobile = constraints.maxWidth < 850;

              if (isMobile) {
                return Column(
                  children: List.generate(plans.length, (index) {
                    final plan = plans[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        bottom: index < plans.length - 1 ? 24 : 0,
                      ),
                      child: _StandaloneCard(
                        plan: plan,
                        isSubscribeEnabled: controller.isSubscribeEnabled(plan),
                        onSubscribe: () {
                          if (controller.isSubscribeEnabled(plan)) {
                            controller.showUpgradeDialogFor(plan);
                          }
                        },
                      ),
                    );
                  }),
                );
              }

              return Wrap(
                spacing: 26,
                runSpacing: 24,
                children: List.generate(plans.length, (index) {
                  final plan = plans[index];
                  final cardWidth =
                      (constraints.maxWidth - 26 * (plans.length - 1)) /
                          plans.length;
                  return SizedBox(
                    width: cardWidth,
                    child: _StandaloneCard(
                      plan: plan,
                      isSubscribeEnabled: controller.isSubscribeEnabled(plan),
                      onSubscribe: () {
                        if (controller.isSubscribeEnabled(plan)) {
                          controller.showUpgradeDialogFor(plan);
                        }
                      },
                    ),
                  );
                }),
              );
            },
          ),
        ],
      );
    });
  }
}

// =====================================================================
// STANDALONE CARD
// =====================================================================

class _StandaloneCard extends StatelessWidget {
  final SubscriptionPlan plan;
  final bool isSubscribeEnabled;
  final VoidCallback onSubscribe;

  const _StandaloneCard({
    required this.plan,
    required this.isSubscribeEnabled,
    required this.onSubscribe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 400),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: const Color(0xFFE2E2E2), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // BLUE HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 26, 20, 30),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF06457F), Color(0xFF397FEA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              children: [
                Text(
                  plan.title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  plan.subtitle.isNotEmpty
                      ? '${plan.subtitle} ${plan.planType}'
                      : plan.planType,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFD5DDF0),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  plan.formattedPrice,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  '+ GST(as applicable)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // FEATURES
          Padding(
            padding: const EdgeInsets.fromLTRB(26, 22, 26, 0),
            child: Column(
              children: List.generate(
                plan.featuresList.length,
                (index) => _FeatureRow(
                  text: plan.featuresList[index],
                  showDivider: index != plan.featuresList.length - 1,
                  iconSize: 24,
                  iconCheckSize: 15,
                ),
              ),
            ),
          ),

          const SizedBox(height: 45),

          // SUBSCRIBE BUTTON
          Padding(
            padding: const EdgeInsets.fromLTRB(26, 0, 26, 28),
            child: SizedBox(
              width: double.infinity,
              height: 44,
              child: ElevatedButton.icon(
                onPressed: isSubscribeEnabled ? onSubscribe : null,
                icon: const Icon(Icons.credit_card_outlined, size: 22),
                label: Text(
                  'Subscribe Now',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                    color: isSubscribeEnabled ? Colors.white : const Color(0xFF999999),
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSubscribeEnabled
                      ? const Color(0xFF1677FF)
                      : const Color(0xFFE8E8E8),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// PRODUCT PLAN CARD (yearly plans)
// =====================================================================

class ProductPlanCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String price;
  final List<String> features;
  final bool isBasic;
  final bool isSubscribeEnabled;
  final VoidCallback onSubscribe;

  const ProductPlanCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.features,
    required this.isBasic,
    required this.isSubscribeEnabled,
    required this.onSubscribe,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      constraints: const BoxConstraints(minHeight: 440),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isBasic ? const Color(0xFF06457F) : const Color(0xFFE2E2E2),
          width: isBasic ? 2 : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // BLUE HEADER
          Container(
            width: double.infinity,
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 26),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF06457F), Color(0xFF397FEA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(24),
                bottomRight: Radius.circular(24),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFFD5DDF0),
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  price,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '+ GST(as applicable)',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          // FEATURES
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: List.generate(
                features.length,
                (index) => _FeatureRow(
                  text: features[index],
                  showDivider: index != features.length - 1,
                  iconSize: 22,
                  iconCheckSize: 14,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // SUBSCRIBE BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SizedBox(
              width: double.infinity,
              height: 42,
              child: ElevatedButton(
                onPressed: isSubscribeEnabled ? onSubscribe : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isSubscribeEnabled
                      ? const Color(0xFF1677FF)
                      : const Color(0xFFE8E8E8),
                  disabledBackgroundColor: const Color(0xFFE8E8E8),
                  foregroundColor: Colors.white,
                  disabledForegroundColor: const Color(0xFF999999),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  'Subscribe Now',
                  style: TextStyle(
                    color: isSubscribeEnabled
                        ? Colors.white
                        : const Color(0xFF999999),
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================================
// REUSABLE FEATURE ROW
// =====================================================================

class _FeatureRow extends StatelessWidget {
  final String text;
  final bool showDivider;
  final double iconSize;
  final double iconCheckSize;

  const _FeatureRow({
    required this.text,
    required this.showDivider,
    this.iconSize = 22,
    this.iconCheckSize = 14,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      decoration: showDivider
          ? const BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Color(0xFFE8E8E8), width: 1),
              ),
            )
          : null,
      child: Row(
        children: [
          Container(
            width: iconSize,
            height: iconSize,
            decoration: const BoxDecoration(
              color: Color(0xFF2DB357),
              shape: BoxShape.circle,
            ),
            child: Icon(Icons.check, color: Colors.white, size: iconCheckSize),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF292D32),
                fontSize: 15,
                fontWeight: FontWeight.w400,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
