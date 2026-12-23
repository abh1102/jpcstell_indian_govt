import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/download_service.dart';
import '../../../app/services/home_service.dart';
import '../../../app/services/report_service.dart';
import '../../../model/report_model.dart';
import '../model/home_carousel_item.dart';
import '../model/key_indicator.dart';
import '../model/latest_news.dart';

class HomeController extends GetxController {
  final HomeService _homeService = HomeService();

  late PageController carouselController;

  final currentCarouselIndex = 0.obs;

  Timer? _carouselTimer;

  // ----------------------------------------------------------
  // AUTO SCROLL (KEY INDICATORS + LATEST NEWS)
  // ----------------------------------------------------------

  final ScrollController indicatorsScrollController = ScrollController();
  final ScrollController newsScrollController = ScrollController();

  Timer? _autoScrollTimer;

  // True while the user is dragging a list, so automatic scrolling
  // never fights the gesture.
  bool _indicatorsUserScrolling = false;
  bool _newsUserScrolling = false;

  /// Pixels advanced on every tick (~50 px/s at one tick per 16 ms).
  static const double _autoScrollStep = 0.8;

  static const Duration _autoScrollInterval = Duration(milliseconds: 16);

  final ReportService _reportService = ReportService();
  final DownloadService _downloadService = DownloadService();

  final isLoadingIndicators = true.obs;
  final isLoadingNews = true.obs;
  final isLoadingReports = true.obs;
  final reportLoadError = RxnString();

  final carouselItems = <HomeCarouselItem>[
    HomeCarouselItem(
      title: 'Data means Business',
      subTitle: 'Comprehensive steel statistics and market intelligence',
      imageUrl: 'https://jpcsteel.co.in/static/images/steel_hero_1.jpg',
    ),

    HomeCarouselItem(
      title: 'Future Past and Present Of Steel',
      subTitle:
          "India's premier organisation for steel industry data and collection",
      imageUrl: 'https://jpcsteel.co.in/static/images/steel_hero_2.jpg',
    ),
  ];

  // ----------------------------------------------------------
  // KEY INDICATORS
  // ----------------------------------------------------------

  final indicators = <KeyIndicator>[].obs;

  // ----------------------------------------------------------
  // LATEST NEWS
  // ----------------------------------------------------------

  final latestNews = <LatestNews>[].obs;

  // ----------------------------------------------------------
  // REPORTS
  // ----------------------------------------------------------

  final reports = <ReportModel>[].obs;
  final downloadingReportUrl = RxnString();
  final downloadProgress = 0.0.obs;
  final downloadedUrls = <String>{}.obs;

  // ----------------------------------------------------------
  // INIT
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();

    carouselController = PageController(viewportFraction: 0.94);

    _startCarousel();
    _startAutoScroll();

    // Fetch data from APIs
    fetchKeyIndicators();
    fetchLatestNews();
    fetchReports();
  }

  // ----------------------------------------------------------
  // API CALLS
  // ----------------------------------------------------------

  Future<void> fetchKeyIndicators() async {
    try {
      isLoadingIndicators.value = true;

      if (kDebugMode) {
        print('Fetching key indicators from API...');
      }

      final result = await _homeService.getKeyIndicators();

      indicators.value = result;

      if (kDebugMode) {
        print('Key indicators loaded: ${result.length} items');
        for (var indicator in result) {
          print('  - ${indicator.title}: ${indicator.displayValue}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching key indicators: $e');
      }
      indicators.value = [];
    } finally {
      isLoadingIndicators.value = false;
    }
  }

  Future<void> fetchLatestNews() async {
    try {
      isLoadingNews.value = true;

      if (kDebugMode) {
        print('Fetching latest news from API...');
      }

      final result = await _homeService.getLatestNews();

      latestNews.value = result;

      if (kDebugMode) {
        print('Latest news loaded: ${result.length} items');
        for (var news in result) {
          print('  - ${news.title}');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error fetching latest news: $e');
      }
      latestNews.value = [];
    } finally {
      isLoadingNews.value = false;
    }
  }

  // ----------------------------------------------------------
  // AUTO CAROUSEL
  // ----------------------------------------------------------

  void _startCarousel() {
    _carouselTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!carouselController.hasClients) {
        return;
      }

      int nextIndex = currentCarouselIndex.value + 1;

      if (nextIndex >= carouselItems.length) {
        nextIndex = 0;
      }

      carouselController.animateToPage(
        nextIndex,
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  // ----------------------------------------------------------
  // PAGE CHANGED
  // ----------------------------------------------------------

  void onCarouselChanged(int index) {
    currentCarouselIndex.value = index;
  }

  // ----------------------------------------------------------
  // AUTO SCROLL
  // ----------------------------------------------------------

  void _startAutoScroll() {
    _autoScrollTimer = Timer.periodic(_autoScrollInterval, (_) {
      _advanceAutoScroll(
        indicatorsScrollController,
        paused: _indicatorsUserScrolling,
      );
      _advanceAutoScroll(newsScrollController, paused: _newsUserScrolling);
    });
  }

  void _advanceAutoScroll(
    ScrollController scrollController, {
    required bool paused,
  }) {
    if (paused || !scrollController.hasClients) {
      return;
    }

    final position = scrollController.position;

    if (position.maxScrollExtent <= 0) {
      return;
    }

    final target = position.pixels + _autoScrollStep;

    if (target >= position.maxScrollExtent) {
      // Stop at the final item.
      if (position.pixels < position.maxScrollExtent) {
        scrollController.jumpTo(position.maxScrollExtent);
      }
    } else {
      scrollController.jumpTo(target);
    }
  }

  // Called by the view while the user is dragging the list.
  void pauseIndicatorsAutoScroll() => _indicatorsUserScrolling = true;

  void resumeIndicatorsAutoScroll() => _indicatorsUserScrolling = false;

  void pauseNewsAutoScroll() => _newsUserScrolling = true;

  void resumeNewsAutoScroll() => _newsUserScrolling = false;

  Future<void> fetchReports() async {
    try {
      isLoadingReports.value = true;
      reportLoadError.value = null;

      if (kDebugMode) {
        print('Fetching reports for home screen...');
      }

      final result = await _reportService.getAllReports();

      reports.value = result;
      await _checkDownloadedStatus(result);

      if (kDebugMode) {
        print('Home reports loaded: ${result.length} items');
      }
    } catch (e) {
      reportLoadError.value = e is ReportApiException
          ? e.message
          : 'Reports could not be loaded.';
      if (kDebugMode) {
        print('Error fetching reports for home: $e');
      }
      reports.value = [];
    } finally {
      isLoadingReports.value = false;
    }
  }

  Future<void> _checkDownloadedStatus(List<ReportModel> reportsList) async {
    final checked = <String>{};
    for (final report in reportsList) {
      final url = report.fileUrl;
      if (url != null && url.isNotEmpty) {
        if (await _downloadService.isDownloaded(url)) {
          checked.add(url);
        }
      }
    }
    downloadedUrls.assignAll(checked);
  }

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

    if (downloadingReportUrl.value != null) return;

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

    downloadingReportUrl.value = url;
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

    downloadingReportUrl.value = null;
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

  Future<void> refreshData() async {
    await Future.wait([
      fetchKeyIndicators(),
      fetchLatestNews(),
      fetchReports(),
    ]);
  }

  // ----------------------------------------------------------
  // CLEANUP
  // ----------------------------------------------------------

  @override
  void onClose() {
    _carouselTimer?.cancel();
    carouselController.dispose();

    _autoScrollTimer?.cancel();
    indicatorsScrollController.dispose();
    newsScrollController.dispose();

    super.onClose();
  }
}
