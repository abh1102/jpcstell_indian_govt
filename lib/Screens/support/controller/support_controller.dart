import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';
import '../model/ticket_model.dart';

class SupportController extends GetxController {
  // ----------------------------------------------------------
  // STATUS SUMMARY
  // ----------------------------------------------------------

  final openCount = '12';
  final inProgressCount = '5';
  final resolvedCount = '45';

  // ----------------------------------------------------------
  // TICKETS
  // ----------------------------------------------------------

  final tickets = <TicketModel>[
    TicketModel(
      ticketId: '#JPC25061001',
      title: 'Report download issue',
      date: '10 Jun 2025',
      status: 'Open',
      statusColor: const Color(0xFF19A65A),
    ),

    TicketModel(
      ticketId: '#JPC25060905',
      title: 'Payment not reflected',
      date: '09 Jun 2025',
      status: 'In Progress',
      statusColor: const Color(0xFFF28B20),
    ),

    TicketModel(
      ticketId: '#JPC25060802',
      title: 'Subscription renewal query',
      date: '08 Jun 2025',
      status: 'Resolved',
      statusColor: const Color(0xFF19A65A),
    ),
  ].obs;

  // ----------------------------------------------------------
  // TICKET TAP
  // ----------------------------------------------------------

  void onTicketTap(TicketModel ticket) {
    // TODO: Open ticket details screen here.
  }

  // ----------------------------------------------------------
  // NAVIGATION
  // ----------------------------------------------------------

  void openNewTicket() {
    Get.toNamed(AppRoutes.newTicket);
  }

  void openAiAssistant() {
    Get.toNamed(AppRoutes.aiAssistant);
  }
}
