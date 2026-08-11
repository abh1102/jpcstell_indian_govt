import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/support_controller.dart';
import '../widgets/chatbot_floating_button.dart';
import '../widgets/status_card.dart';
import '../widgets/ticket_item.dart';

class SupportScreen extends GetView<SupportController> {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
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
                color: const Color(0xFF0D5CFF),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Row(
                children: [
                  Icon(
                    Icons.add,
                    size: 13,
                    color: Colors.white,
                  ),
                  SizedBox(width: 3),
                  Text(
                    'New Ticket',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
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
        child: Obx(
          () => ListView(
            padding: const EdgeInsets.fromLTRB(8, 10, 8, 90),
            children: [

              // ======================================================
              // STATUS CARDS
              // ======================================================
              Row(
                children: [
                  Expanded(
                    child: StatusCard(
                      title: 'Open',
                      count: controller.openCount,
                      color: const Color(0xFF1858D9),
                      background: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 6),

                  Expanded(
                    child: StatusCard(
                      title: 'In Progress',
                      count: controller.inProgressCount,
                      color: const Color(0xFFF28B20),
                      background: Colors.white,
                    ),
                  ),

                  const SizedBox(width: 6),

                  Expanded(
                    child: StatusCard(
                      title: 'Resolved',
                      count: controller.resolvedCount,
                      color: const Color(0xFF18A957),
                      background: Colors.white,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 14),

              // ======================================================
              // MY TICKETS HEADER
              // ======================================================
              Row(
                children: [
                  const Text(
                    'My Tickets',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF252B33),
                    ),
                  ),

                  const Spacer(),

                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'View All',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1556D8),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 6),

              // ======================================================
              // TICKETS
              // ======================================================
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.03),
                      blurRadius: 8,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    for (var index = 0; index < controller.tickets.length; index++) ...[
                      if (index > 0)
                        const Divider(
                          height: 1,
                          thickness: 0.5,
                          color: Color(0xFFE8ECF1),
                        ),

                      TicketItem(
                        ticket: controller.tickets[index],
                        onTap: () =>
                            controller.onTicketTap(controller.tickets[index]),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      // ============================================================
      // CHATBOT FLOATING BUTTON
      // ============================================================
      floatingActionButton: ChatbotFloatingButton(
        onTap: controller.openAiAssistant,
      ),
    );
  }
}
