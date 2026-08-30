import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/notification_controller.dart';
import '../widgets/notification_card.dart';

class NotificationScreen extends GetView<NotificationController> {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      // =========================================================
      // APP BAR
      // =========================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Notifications',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),

            Obx(
              () {
                final count = controller.unreadCount;

                if (count == 0) {
                  return const SizedBox.shrink();
                }

                return Container(
                  margin: const EdgeInsets.only(left: 6),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.25),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    '$count',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: controller.markAllAsRead,
            child: const Text(
              'Mark all as read',
              style: TextStyle(
                color: Colors.white,
                fontSize: 11,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(3),
          child: Obx(() {
            if (!controller.isDownloading.value) {
              return const SizedBox.shrink();
            }

            return LinearProgressIndicator(
              value: controller.downloadProgress.value,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              valueColor: const AlwaysStoppedAnimation<Color>(
                Color(0xFF4FC3F7),
              ),
              minHeight: 3,
            );
          }),
        ),
      ),

      // =========================================================
      // BODY
      // =========================================================
      body: SafeArea(
        child: Obx(() {
          // Loading state
          if (controller.isLoading.value) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF064E8C),
              ),
            );
          }

          // Error state
          if (controller.errorMessage.value.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: Color(0xFF9AA3AE),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    controller.errorMessage.value,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4E555D),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextButton(
                    onPressed: controller.fetchNotifications,
                    child: const Text(
                      'Retry',
                      style: TextStyle(
                        color: Color(0xFF064E8C),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          // Empty state
          if (controller.notifications.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_none_rounded,
                    size: 48,
                    color: Color(0xFF9AA3AE),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No notifications yet',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF4E555D),
                    ),
                  ),
                ],
              ),
            );
          }

          // Notifications list
          return RefreshIndicator(
            onRefresh: controller.fetchNotifications,
            color: const Color(0xFF064E8C),
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(
                8,
                8,
                8,
                20,
              ),
              itemCount: controller.notifications.length,
              itemBuilder: (context, index) {
                final notification = controller.notifications[index];

                return NotificationCard(
                  title: notification.title,
                  message: notification.message,
                  date: notification.formattedDate,
                  unread: !notification.isRead,
                  onTap: () => controller.markAsRead(index),
                );
              },
            ),
          );
        }),
      ),
    );
  }
}
