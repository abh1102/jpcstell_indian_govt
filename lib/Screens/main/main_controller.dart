import 'package:get/get.dart';
class MainController extends GetxController {
  // Tab order:
  // 0 Industry
  // 1 Subscription
  // 2 Home
  // 3 Report
  // 4 Support

  static const int homeTabIndex = 2;

  final currentIndex = homeTabIndex.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}

