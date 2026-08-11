import 'package:flutter/material.dart';

class TicketModel {
  final String ticketId;
  final String title;
  final String date;
  final String status;
  final Color statusColor;

  const TicketModel({
    required this.ticketId,
    required this.title,
    required this.date,
    required this.status,
    required this.statusColor,
  });
}
