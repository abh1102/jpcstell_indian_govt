import 'package:get/get.dart';

import '../controller/price_controller.dart';

class PriceBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PriceController>(
      () => PriceController(),
    );
  }
}
