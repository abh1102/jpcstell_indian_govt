import 'package:flutter/material.dart';

class TicketModel {
  final String ticketId;
  final String title;
  final String date;
  final String status;
  final String category;
  final String priority;
  final String description;

  const TicketModel({
    required this.ticketId,
    required this.title,
    required this.date,
    required this.status,
    this.category = '',
    this.priority = 'Medium',
    this.description = '',
  });

  Color get statusColor {
    switch (status.toLowerCase()) {
      case 'open':
        return const Color(0xFF19A65A);
      case 'in progress':
        return const Color(0xFFF28B20);
      case 'resolved':
        return const Color(0xFF18A957);
      default:
        return const Color(0xFF19A65A);
    }
  }

  Map<String, dynamic> toJson() {
    return {
      'ticketId': ticketId,
      'title': title,
      'date': date,
      'status': status,
      'category': category,
      'priority': priority,
      'description': description,
    };
  }

  factory TicketModel.fromJson(Map<String, dynamic> json) {
    return TicketModel(
      ticketId: (json['ticketId'] ?? '') as String,
      title: (json['title'] ?? '') as String,
      date: (json['date'] ?? '') as String,
      status: (json['status'] ?? 'Open') as String,
      category: (json['category'] ?? '') as String,
      priority: (json['priority'] ?? 'Medium') as String,
      description: (json['description'] ?? '') as String,
    );
  }
}
