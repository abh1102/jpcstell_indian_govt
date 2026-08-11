import 'package:get/get.dart';

import '../controller/industry_controller.dart';

class IndustryBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IndustryController>(
      () => IndustryController(),
    );
  }
}
