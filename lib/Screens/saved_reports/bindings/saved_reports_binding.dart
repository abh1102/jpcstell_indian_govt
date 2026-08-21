import 'package:get/get.dart';

import '../controller/saved_reports_controller.dart';

class SavedReportsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SavedReportsController>(
      () => SavedReportsController(),
    );
  }
}
