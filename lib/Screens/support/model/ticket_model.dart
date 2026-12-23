import 'package:flutter/material.dart';

class TicketModel {
  final int? id;
  final String ticketId;
  final String title;
  final String date;
  final String status;
  final String category;
  final String priority;
  final String description;
  final String? attachment;
  final int? user;

  const TicketModel({
    this.id,
    required this.ticketId,
    required this.title,
    required this.date,
    required this.status,
    this.category = '',
    this.priority = 'Medium',
    this.description = '',
    this.attachment,
    this.user,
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
      if (id != null) 'id': id,
      'ticket_id': ticketId,
      'description': title,
      'date': date,
      'status': status,
      'category': category,
      'priority': priority,
    };
  }

  /// Creates a TicketModel from the API response.
  /// The API returns snake_case fields like ticket_id, created_at, etc.
  factory TicketModel.fromJson(Map<String, dynamic> json) {
    final createdAt = json['created_at'] as String? ?? '';
    final dateStr = _formatDate(createdAt);

    return TicketModel(
      id: json['id'] as int?,
      ticketId: (json['ticket_id'] ?? '') as String,
      title:
          (json['title'] ?? json['subject'] ?? json['description'] ?? '')
              as String,
      date: dateStr,
      status: (json['status'] ?? 'open') as String,
      category: (json['category'] ?? '') as String,
      priority: (json['priority'] ?? 'Medium') as String,
      description: (json['description'] ?? '') as String,
      attachment: json['attachment'] as String?,
      user: json['user'] as int?,
    );
  }

  /// Creates a TicketModel from local SharedPreferences storage.
  factory TicketModel.fromLocalJson(Map<String, dynamic> json) {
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

  /// Formats ISO 8601 datetime string to 'dd MMM yyyy' format.
  static String _formatDate(String isoDate) {
    if (isoDate.isEmpty) return '';
    try {
      final dt = DateTime.parse(isoDate);
      const months = [
        '',
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'May',
        'Jun',
        'Jul',
        'Aug',
        'Sep',
        'Oct',
        'Nov',
        'Dec',
      ];
      return '${dt.day.toString().padLeft(2, '0')} ${months[dt.month]} ${dt.year}';
    } catch (_) {
      return isoDate;
    }
  }
}
