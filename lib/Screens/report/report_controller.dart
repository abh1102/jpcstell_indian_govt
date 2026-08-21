import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../app/services/download_service.dart';
import '../../app/services/report_service.dart';
import '../../model/report_model.dart';

class ReportController extends GetxController {
  // ----------------------------------------------------------
  // SERVICES
  // ----------------------------------------------------------

  final ReportService _reportService = ReportService();
  final DownloadService _downloadService = DownloadService();

  // ----------------------------------------------------------
  // SELECTED TAB
  // ----------------------------------------------------------

  final selectedCategory = 'All'.obs;

  // ----------------------------------------------------------
  // SEARCH
  // ----------------------------------------------------------

  final searchQuery = ''.obs;
  final isSearchActive = false.obs;

  final TextEditingController searchController = TextEditingController();

  // ----------------------------------------------------------
  // LOADING STATE
  // ----------------------------------------------------------

  final isLoading = true.obs;

  // ----------------------------------------------------------
  // DOWNLOAD STATE
  // ----------------------------------------------------------

  /// Tracks which report URL is currently being downloaded.
  final downloadingUrl = RxnString();

  /// Download progress 0.0 – 1.0 for the active download.
  final downloadProgress = 0.0.obs;

  /// Set of URLs that are already downloaded locally.
  final downloadedUrls = <String>{}.obs;

  // ----------------------------------------------------------
  // CATEGORIES
  // ----------------------------------------------------------

  final categories = [
    'All',
    'Publication',
    'Report',
  ];

  // ----------------------------------------------------------
  // REPORT DATA
  // ----------------------------------------------------------

  final reports = <ReportModel>[].obs;

  // ----------------------------------------------------------
  // FILTERED DATA
  // ----------------------------------------------------------

  List<ReportModel> get filteredReports {
    List<ReportModel> result = reports.toList();

    // Filter by category
    if (selectedCategory.value != 'All') {
      result = result
          .where((report) => report.category == selectedCategory.value)
          .toList();
    }

    // Filter by search query
    final query = searchQuery.value.trim().toLowerCase();
    if (query.isNotEmpty) {
      result = result
          .where((report) => report.title.toLowerCase().contains(query))
          .toList();
    }

    return result;
  }

  // ----------------------------------------------------------
  // INIT
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();
    fetchReports();
  }

  // ----------------------------------------------------------
  // API CALLS
  // ----------------------------------------------------------

  Future<void> fetchReports() async {
    try {
      isLoading.value = true;

      if (kDebugMode) {
        print('Fetching reports from API...');
      }

      final result = await _reportService.getAllReports();

      reports.value = result;

      // Check which reports are already downloaded
      await _checkDownloadedStatus(result);

      if (kDebugMode) {
        print('Reports loaded: ${result.length} items');
        for (var report in result) {
          print('  - ${report.title} [${report.category}]');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching reports: $e');
      }
      reports.value = [];
    } finally {
      isLoading.value = false;
    }
  }

  // ----------------------------------------------------------
  // CHANGE CATEGORY
  // ----------------------------------------------------------

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  // ----------------------------------------------------------
  // SEARCH
  // ----------------------------------------------------------

  void toggleSearch() {
    if (isSearchActive.value) {
      closeSearch();
    } else {
      isSearchActive.value = true;
    }
  }

  void closeSearch() {
    isSearchActive.value = false;
    searchQuery.value = '';
    searchController.clear();
  }

  void updateSearch(String query) {
    searchQuery.value = query;
  }

  // ----------------------------------------------------------
  // DOWNLOAD
  // ----------------------------------------------------------

  Future<void> downloadReport(ReportModel report) async {
    final url = report.fileUrl;
    if (url == null || url.isEmpty) {
      Get.snackbar(
        'Error',
        'No download URL available for this report',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // If already downloading, ignore tap
    if (downloadingUrl.value != null) return;

    // Check if already downloaded
    final alreadyDownloaded = await _downloadService.isDownloaded(url);
    if (alreadyDownloaded) {
      Get.snackbar(
        'Already Downloaded',
        '${report.title} is already saved',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
      return;
    }

    // Start download
    downloadingUrl.value = url;
    downloadProgress.value = 0.0;

    Get.snackbar(
      'Downloading',
      '${report.title}…',
      snackPosition: SnackPosition.TOP,
      duration: const Duration(seconds: 3),
      showProgressIndicator: true,
    );

    final file = await _downloadService.downloadFile(
      url: url,
      onProgress: (received, total) {
        if (total > 0) {
          downloadProgress.value = received / total;
        }
      },
    );

    downloadingUrl.value = null;
    downloadProgress.value = 0.0;

    if (file != null) {
      downloadedUrls.add(url);

      Get.snackbar(
        'Download Complete',
        '${report.title} available to Saved Reports',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 4),
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    } else {
      Get.snackbar(
        'Download Failed',
        'Could not download ${report.title}',
        snackPosition: SnackPosition.TOP,
        duration: const Duration(seconds: 2),
      );
    }
  }

  // ----------------------------------------------------------
  // REFRESH
  // ----------------------------------------------------------

  Future<void> refreshReports() async {
    await fetchReports();
  }

  // ----------------------------------------------------------
  // CHECK DOWNLOADED STATUS
  // ----------------------------------------------------------

  Future<void> _checkDownloadedStatus(List<ReportModel> reports) async {
    final checked = <String>{};
    for (final report in reports) {
      final url = report.fileUrl;
      if (url != null && url.isNotEmpty) {
        if (await _downloadService.isDownloaded(url)) {
          checked.add(url);
        }
      }
    }
    downloadedUrls.assignAll(checked);
  }

  /// Re-check which reports are still on disk.
  /// Call this when returning from Saved Reports after deletions.
  Future<void> refreshDownloadedStatus() async {
    await _checkDownloadedStatus(reports);
  }
}
