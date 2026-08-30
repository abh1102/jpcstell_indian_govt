import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/notification_model.dart';
import '../../../app/services/notification_service.dart';
import '../../../app/services/download_service.dart';
import '../../pdf_viewer/view/pdf_viewer_screen.dart';

class NotificationController extends GetxController {
  final NotificationService _notificationService = NotificationService();
  final DownloadService _downloadService = DownloadService();

  // ----------------------------------------------------------
  // STATE
  // ----------------------------------------------------------

  final notifications = <NotificationModel>[].obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;
  final isDownloading = false.obs;
  final downloadProgress = 0.0.obs;

  // ----------------------------------------------------------
  // LIFECYCLE
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();
    fetchNotifications();
  }

  // ----------------------------------------------------------
  // FETCH NOTIFICATIONS
  // ----------------------------------------------------------

  Future<void> fetchNotifications() async {
    isLoading.value = true;
    errorMessage.value = '';

    try {
      final result = await _notificationService.getNotifications();
      notifications.assignAll(result);
    } catch (e) {
      errorMessage.value = 'Failed to load notifications';
    } finally {
      isLoading.value = false;
    }
  }

  // ----------------------------------------------------------
  // UNREAD COUNT
  // ----------------------------------------------------------

  int get unreadCount =>
      notifications.where((notification) => !notification.isRead).length;

  // ----------------------------------------------------------
  // MARK SINGLE AS READ
  // ----------------------------------------------------------

  Future<void> markAsRead(int index) async {
    final notification = notifications[index];

    if (!notification.isRead) {
      // Optimistically update UI
      notifications[index] = notification.copyWith(isRead: true);

      // Persist to backend
      await _notificationService.markNotificationAsRead(
        notificationId: notification.id,
      );
    }

    // Handle PDF tap
    if (notification.pdf != null && notification.pdf!.isNotEmpty) {
      await downloadAndOpenPdf(notification);
    }
  }

  // ----------------------------------------------------------
  // MARK ALL AS READ
  // ----------------------------------------------------------

  Future<void> markAllAsRead() async {
    for (var index = 0; index < notifications.length; index++) {
      final notification = notifications[index];

      if (!notification.isRead) {
        // Optimistically update UI
        notifications[index] = notification.copyWith(isRead: true);

        // Persist to backend
        await _notificationService.markNotificationAsRead(
          notificationId: notification.id,
        );
      }
    }
  }

  // ----------------------------------------------------------
  // DOWNLOAD & OPEN PDF
  // ----------------------------------------------------------

  Future<void> downloadAndOpenPdf(NotificationModel notification) async {
    if (isDownloading.value) return;

    isDownloading.value = true;
    downloadProgress.value = 0.0;

    try {
      // Check if already downloaded
      final alreadyDownloaded = await _downloadService.isDownloaded(
        notification.pdf!,
      );

      if (alreadyDownloaded) {
        final files = await _downloadService.getDownloadedFiles();
        final fileName = _fileNameFromUrl(notification.pdf!);
        final existing = files.firstWhereOrNull(
          (f) => f.name == fileName,
        );

        if (existing != null) {
          _openPdfViewer(existing.path, notification.title);
          return;
        }
      }

      // Download the PDF with progress tracking
      final file = await _downloadService.downloadFile(
        url: notification.pdf!,
        onProgress: (received, total) {
          if (total > 0) {
            downloadProgress.value = received / total;
          }
        },
      );

      if (file != null) {
        downloadProgress.value = 1.0;
        _openPdfViewer(file.path, notification.title);
      } else {
        Get.snackbar(
          'Error',
          'Failed to download PDF',
          snackPosition: SnackPosition.TOP,
          duration: const Duration(seconds: 2),
        );
      }
    } catch (e) {
      if (kDebugMode) {
        print('NotificationController: Error opening PDF – $e');
      }
      Get.snackbar(
        'Error',
        'Failed to open PDF',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    } finally {
      isDownloading.value = false;
      downloadProgress.value = 0.0;
    }
  }

  // ----------------------------------------------------------
  // HELPERS
  // ----------------------------------------------------------

  void _openPdfViewer(String filePath, String title) {
    Get.to(
      () => PdfViewerScreen(
        filePath: filePath,
        title: _cleanName(title),
      ),
    );
  }

  String _cleanName(String name) {
    return name
        .replaceAll('_', ' ')
        .replaceAll('-', ' ');
  }

  String _fileNameFromUrl(String url) {
    final uri = Uri.parse(url);
    final pathSegments = uri.pathSegments;
    if (pathSegments.isNotEmpty) {
      return pathSegments.last;
    }
    return 'download_${DateTime.now().millisecondsSinceEpoch}';
  }
}
