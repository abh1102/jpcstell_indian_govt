import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controller/support_controller.dart';
import '../widgets/chatbot_floating_button.dart';
import '../widgets/status_card.dart';
import '../widgets/ticket_item.dart';

class SupportScreen extends GetView<SupportController> {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Support Tickets',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          TextButton(
            onPressed: controller.openNewTicket,
            child: Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 9,
                vertical: 5,
              ),
              decoration: BoxDecoration(
                color: AppColors.accentBlue,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.add,
                    size: 13,
                    color: AppColors.white,
                  ),
                  SizedBox(width: 3),
                  Text(
                    'New Ticket',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 5),
        ],
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: SafeArea(
        child: Obx(() {
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primaryDark,
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => controller.loadTickets(),
            color: AppColors.primaryDark,
            child: ListView(
              padding: const EdgeInsets.fromLTRB(8, 10, 8, 90),
              physics: const AlwaysScrollableScrollPhysics(),
              children: [

                const SizedBox(height: 6),

                // ======================================================
                // TICKETS OR EMPTY STATE
                // ======================================================
                if (controller.tickets.isEmpty)
                  _buildEmptyState()
                else
                  ...List.generate(
                    controller.tickets.length,
                    (index) => Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: TicketItem(
                        ticket: controller.tickets[index],
                        onTap: () =>
                            controller.onTicketTap(controller.tickets[index]),
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ),

      // ============================================================
      // CHATBOT FLOATING BUTTON
      // ============================================================
      floatingActionButton: ChatbotFloatingButton(
        onTap: controller.openAiAssistant,
      ),
    );
  }

  // ==============================================================
  // EMPTY STATE
  // ==============================================================

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      child: const Column(
        children: [
          Icon(
            Icons.support_agent_outlined,
            size: 56,
            color: AppColors.iconDisabled,
          ),
          SizedBox(height: 12),
          Text(
            'No tickets yet',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: AppColors.textSecondary,
            ),
          ),
          SizedBox(height: 6),
          Text(
            'Tap "New Ticket" to create your first support ticket',
            style: TextStyle(
              fontSize: 12,
              color: AppColors.textTimestamp,
            ),
          ),
        ],
      ),
    );
  }
}
