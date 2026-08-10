import 'package:get/get.dart';

class MainController extends GetxController {
  // Tab order in the bottom bar:
  // 0 Price, 1 Home, 2 Report, 3 Support
  static const int homeTabIndex = 1;

  // Reactive state
  final currentIndex = homeTabIndex.obs;

  void changeTab(int index) {
    currentIndex.value = index;
  }
}
