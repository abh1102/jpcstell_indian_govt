import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/notification_model.dart';

class NotificationController extends GetxController {
  // ----------------------------------------------------------
  // NOTIFICATIONS
  // ----------------------------------------------------------

  final notifications = <NotificationModel>[
    NotificationModel(
      title: 'New Report Published',
      message: 'Annual Statistics 2023-24 is now available for download.',
      date: '10 Jun 2025 - 10:30 AM',
      icon: Icons.notifications_active_outlined,
      iconColor: const Color(0xFF8064D8),
      iconBackground: const Color(0xFFF1EDFF),
      unread: true,
    ),

    NotificationModel(
      title: 'Market Price Update',
      message: 'TMT Bar price updated in Mumbai.',
      date: '10 Jun 2025 - 09:15 AM',
      icon: Icons.currency_rupee_rounded,
      iconColor: const Color(0xFF27A86B),
      iconBackground: const Color(0xFFEAF9F1),
    ),

    NotificationModel(
      title: 'Subscription Reminder',
      message: 'Your subscription will expire on 31 Mar 2026.',
      date: '10 Jun 2025 - 08:20 AM',
      icon: Icons.calendar_month_outlined,
      iconColor: const Color(0xFF5477D7),
      iconBackground: const Color(0xFFEDF2FF),
    ),

    NotificationModel(
      title: 'Industry News',
      message: "India's steel exports rise 15% in Apr-May 2025.",
      date: '08 Jun 2025 - 04:45 PM',
      icon: Icons.star_outline_rounded,
      iconColor: const Color(0xFF8B63D8),
      iconBackground: const Color(0xFFF3EDFF),
    ),
  ].obs;

  // ----------------------------------------------------------
  // UNREAD COUNT
  // ----------------------------------------------------------

  int get unreadCount =>
      notifications.where((notification) => notification.unread).length;

  // ----------------------------------------------------------
  // MARK SINGLE AS READ
  // ----------------------------------------------------------

  void markAsRead(int index) {
    final notification = notifications[index];

    if (notification.unread) {
      notifications[index] = notification.copyWith(unread: false);
    }

    // TODO:
    // Later navigate to the notification details screen here.
  }

  // ----------------------------------------------------------
  // MARK ALL AS READ
  // ----------------------------------------------------------

  void markAllAsRead() {
    for (var index = 0; index < notifications.length; index++) {
      final notification = notifications[index];

      if (notification.unread) {
        notifications[index] = notification.copyWith(unread: false);
      }
    }
  }
}
