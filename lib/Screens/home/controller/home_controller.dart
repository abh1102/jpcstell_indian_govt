import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../app/services/home_service.dart';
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


  final isLoadingIndicators = true.obs;
  final isLoadingNews = true.obs;

  final carouselItems = <HomeCarouselItem>[
    HomeCarouselItem(
      title: 'Data means Business',
      subTitle:'Comprehensive steel statistics and market intelligence',
      imageUrl:
      'https://jpcsteel.co.in/static/images/steel_hero_1.jpg',
    ),

    HomeCarouselItem(
      title: 'Future Past and Present Of Steel',
      subTitle:"India's premier organisation for steel industry data and collection",
      imageUrl:
      'https://jpcsteel.co.in/static/images/steel_hero_2.jpg',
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
  // INIT
  // ----------------------------------------------------------

  @override
  void onInit() {
    super.onInit();

    carouselController = PageController(
      viewportFraction: 0.94,
    );

    _startCarousel();
    _startAutoScroll();

    // Fetch data from APIs
    fetchKeyIndicators();
    fetchLatestNews();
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
    _carouselTimer = Timer.periodic(
      const Duration(seconds: 4),
          (_) {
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
      },
    );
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
      _advanceAutoScroll(
        newsScrollController,
        paused: _newsUserScrolling,
      );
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

    // Already at the end, or nothing to scroll (content fits):
    // stop there for good until the content grows again.
    if (position.pixels >= position.maxScrollExtent) {
      return;
    }

    final target = (position.pixels + _autoScrollStep)
        .clamp(position.minScrollExtent, position.maxScrollExtent)
        .toDouble();

    scrollController.jumpTo(target);
  }

  // Called by the view while the user is dragging the list.
  void pauseIndicatorsAutoScroll() => _indicatorsUserScrolling = true;

  void resumeIndicatorsAutoScroll() => _indicatorsUserScrolling = false;

  void pauseNewsAutoScroll() => _newsUserScrolling = true;

  void resumeNewsAutoScroll() => _newsUserScrolling = false;

  // ----------------------------------------------------------
  // REFRESH
  // ----------------------------------------------------------

  Future<void> refreshData() async {
    await Future.wait([
      fetchKeyIndicators(),
      fetchLatestNews(),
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
