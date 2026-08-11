import 'package:flutter/material.dart';

class NotificationModel {
  final String title;
  final String message;
  final String date;
  final IconData icon;
  final Color iconColor;
  final Color iconBackground;
  final bool unread;

  const NotificationModel({
    required this.title,
    required this.message,
    required this.date,
    required this.icon,
    required this.iconColor,
    required this.iconBackground,
    this.unread = false,
  });

  NotificationModel copyWith({bool? unread}) {
    return NotificationModel(
      title: title,
      message: message,
      date: date,
      icon: icon,
      iconColor: iconColor,
      iconBackground: iconBackground,
      unread: unread ?? this.unread,
    );
  }
}
