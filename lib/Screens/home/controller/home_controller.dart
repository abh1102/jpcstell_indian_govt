import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/home_carousel_item.dart';
import '../model/key_indicator.dart';
import '../model/latest_news.dart';

class HomeController extends GetxController {
  // ----------------------------------------------------------
  // CAROUSEL
  // ----------------------------------------------------------

  late PageController carouselController;

  final currentCarouselIndex = 0.obs;

  Timer? _carouselTimer;

  // ----------------------------------------------------------
  // CAROUSEL DATA
  // ----------------------------------------------------------

  final carouselItems = <HomeCarouselItem>[
    HomeCarouselItem(
      title: 'Building India\nStronger with Steel',
      imageUrl:
      'https://images.unsplash.com/photo-1727528651125-4e8d5e4e7a4c?auto=format&fit=crop&w=1200&q=80',
    ),

    HomeCarouselItem(
      title: 'Powering India\'s\nInfrastructure',
      imageUrl:
      'https://images.unsplash.com/photo-1504917595217-d4dc5ebe6122?auto=format&fit=crop&w=1200&q=80',
    ),
  ];

  // ----------------------------------------------------------
  // KEY INDICATORS
  // ----------------------------------------------------------

  final indicators = <KeyIndicator>[
    KeyIndicator(
      title: 'Crude Steel',
      value: '60.36',
      unit: 'MT',
      change: '+4.2%',
      isPositive: true,
    ),
    KeyIndicator(
      title: 'Finished Steel',
      value: '71.96',
      unit: 'MT',
      change: '+5.1%',
      isPositive: true,
    ),
    KeyIndicator(
      title: 'Consumption',
      value: '67.70',
      unit: 'MT',
      change: '+7.2%',
      isPositive: true,
    ),
  ];

  // ----------------------------------------------------------
  // LATEST NEWS
  // ----------------------------------------------------------

  final latestNews = <LatestNews>[
    LatestNews(
      title: 'India\'s Crude Steel Production',
      description:
      'India\'s crude steel production continues to grow strongly.',
      date: '10 Jun 2025',
      image: 'https://images.unsplash.com/photo-1504917595217-d4dc5ebe6122?auto=format&fit=crop&w=1200&q=80',
    ),

    LatestNews(
      title: 'Steel Industry Outlook',
      description:
      'Indian steel industry shows positive growth across sectors.',
      date: '08 Jun 2025',
      image: 'assets/images/home/news_2.jpg',
    ),
  ];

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
  // CLEANUP
  // ----------------------------------------------------------

  @override
  void onClose() {
    _carouselTimer?.cancel();
    carouselController.dispose();

    super.onClose();
  }
}
