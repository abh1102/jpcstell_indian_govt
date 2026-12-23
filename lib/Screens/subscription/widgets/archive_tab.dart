import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/subscription_controller.dart';

class ArchiveTab extends StatelessWidget {
  const ArchiveTab({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<SubscriptionController>();
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }
      final plans = controller.archivedPlans;
      if (plans.isEmpty) {
        return const Center(child: Text('No archived reports available.'));
      }
      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(24, 45, 24, 80),
        itemCount: plans.length + 1,
        separatorBuilder: (_, __) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          if (index == 0) {
            return Text(
              'Archived Reports',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            );
          }
          final plan = plans[index - 1];
          return Card(
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  color: const Color(0xFF104D86),
                  child: Column(
                    children: [
                      Text(
                        plan.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (plan.financialYear.isNotEmpty ||
                          plan.planType.isNotEmpty)
                        Text(
                          [
                            plan.financialYear,
                            plan.planType,
                          ].where((s) => s.isNotEmpty).join(' '),
                          style: const TextStyle(color: Colors.white70),
                        ),
                      const SizedBox(height: 12),
                      Text(
                        plan.formattedPrice,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
                for (final feature in plan.featuresList)
                  ListTile(
                    leading: const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                    ),
                    title: Text(feature),
                  ),
              ],
            ),
          );
        },
      );
    });
  }
}
