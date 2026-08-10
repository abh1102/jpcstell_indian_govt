import 'package:get/get.dart';

import '../../model/report_model.dart';

class ReportController extends GetxController {
  // ----------------------------------------------------------
  // SELECTED TAB
  // ----------------------------------------------------------

  final selectedCategory = 'All'.obs;

  // ----------------------------------------------------------
  // CATEGORIES
  // ----------------------------------------------------------

  final categories = [
    'All',
    'Annual',
    'Monthly',
    'Bulletin',
    'Database',
  ];

  // ----------------------------------------------------------
  // REPORT DATA
  // ----------------------------------------------------------

  final reports = <ReportModel>[
    ReportModel(
      title: 'Annual Statistics of Indian\nIron & Steel Industry 2023-24',
      fileType: 'PDF',
      fileSize: '4.8 MB',
      category: 'Annual',
    ),

    ReportModel(
      title: 'Indian Iron & Steel Database\nApril 2026',
      fileType: 'Excel',
      fileSize: '2.3 MB',
      category: 'Database',
    ),

    ReportModel(
      title: 'JPC Bulletin\nMay 2025',
      fileType: 'PDF',
      fileSize: '3.6 MB',
      category: 'Bulletin',
    ),

    ReportModel(
      title: 'Monthly Report\nApril 2025',
      fileType: 'PDF',
      fileSize: '1.9 MB',
      category: 'Monthly',
    ),

    ReportModel(
      title: 'Steel Trade Report\nApril-May 2025',
      fileType: 'PDF',
      fileSize: '2.1 MB',
      category: 'Monthly',
    ),

    ReportModel(
      title: 'Annual Steel Production Report\n2024-25',
      fileType: 'PDF',
      fileSize: '5.2 MB',
      category: 'Annual',
    ),

    ReportModel(
      title: 'Steel Industry Database\nMarch 2026',
      fileType: 'Excel',
      fileSize: '3.1 MB',
      category: 'Database',
    ),
  ];

  // ----------------------------------------------------------
  // FILTERED DATA
  // ----------------------------------------------------------

  List<ReportModel> get filteredReports {
    if (selectedCategory.value == 'All') {
      return reports;
    }

    return reports
        .where(
          (report) =>
      report.category == selectedCategory.value,
    )
        .toList();
  }

  // ----------------------------------------------------------
  // CHANGE CATEGORY
  // ----------------------------------------------------------

  void selectCategory(String category) {
    selectedCategory.value = category;
  }

  // ----------------------------------------------------------
  // DOWNLOAD
  // ----------------------------------------------------------

  void downloadReport(ReportModel report) {
    // TODO:
    // Later call your API/download service here.

    Get.snackbar(
      'Download',
      '${report.title.replaceAll('\n', ' ')} download started',
      snackPosition: SnackPosition.BOTTOM,
      duration: const Duration(seconds: 2),
    );
  }
}