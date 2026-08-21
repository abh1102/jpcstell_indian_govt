import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/download_service.dart';
import '../../pdf_viewer/view/pdf_viewer_screen.dart';

class SavedReportsController extends GetxController {
  // ----------------------------------------------------------
  // SERVICE
  // ----------------------------------------------------------

  final DownloadService _downloadService = DownloadService();

  // ----------------------------------------------------------
  // STATE
  // ----------------------------------------------------------

  final isLoading = true.obs;
  final files = <DownloadedFile>[].obs;

  // ----------------------------------------------------------
  // INIT
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();
    loadFiles();
  }

  // ----------------------------------------------------------
  // LOAD FILES
  // ----------------------------------------------------------

  Future<void> loadFiles() async {
    try {
      isLoading.value = true;

      final result = await _downloadService.getDownloadedFiles();
      files.value = result;

      if (kDebugMode) {
        print('SavedReports: ${result.length} files found');
        for (final f in result) {
          print('  - ${f.name} (${f.sizeDisplay})');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('SavedReports: Error loading files – $e');
      }
      files.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  // ----------------------------------------------------------
  // OPEN FILE
  // ----------------------------------------------------------

  void openFile(DownloadedFile file) {
    final isPdf = file.name.toLowerCase().endsWith('.pdf');

    if (isPdf) {
      // Open PDF in-app with flutter_pdfview
      Get.to(
        () => PdfViewerScreen(
          filePath: file.path,
          title: _cleanName(file.name),
        ),
      );
    } else {
      // For non-PDF files, show info
      Get.snackbar(
        'Info',
        'Only PDF files can be viewed in-app',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // ----------------------------------------------------------
  // DELETE FILE
  // ----------------------------------------------------------

  Future<void> deleteFile(DownloadedFile file) async {
    Get.dialog(
      AlertDialog(
        backgroundColor: const Color(0xFFEAF3FF),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          'Delete File',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            color: Color(0xFF1976D2),
          ),
        ),
        content: Text(
          'Remove "${_cleanName(file.name)}" from saved reports?',
          style: const TextStyle(
            color: Colors.black87,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: Color(0xFF1976D2),
              ),
            ),
          ),
          TextButton(
            onPressed: () async {
              Get.back();

              final deleted =
              await _downloadService.deleteFile(file.path);

              if (deleted) {
                files.remove(file);

                Get.snackbar(
                  'Deleted',
                  '${_cleanName(file.name)} removed',
                  snackPosition: SnackPosition.TOP,
                  duration: const Duration(seconds: 2),
                  backgroundColor: const Color(0xFF1976D2),
                  colorText: Colors.white,
                );
              }
            },
            child: const Text(
              'Delete',
              style: TextStyle(
                color: Colors.red,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
  // ----------------------------------------------------------
  // REFRESH
  // ----------------------------------------------------------

  Future<void> refreshFiles() async {
    await loadFiles();
  }

  // ----------------------------------------------------------
  // HELPERS
  // ----------------------------------------------------------

  String _cleanName(String name) {
    return name
        .replaceAll('_', ' ')
        .replaceAll('-', ' ')
        .replaceFirst(RegExp(r'\.[^.]+$'), '');
  }
}
