import 'package:get/get.dart';

import '../home/bindings/home_bindings.dart';
import '../home/controller/home_controller.dart';
import '../industry/bindings/industry_binding.dart';
import '../price/bindings/price_binding.dart';
import '../report/report_binding.dart';
import '../support/bindings/support_binding.dart';
import 'main_controller.dart';


class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(
          () => MainController(),
    );

    Get.lazyPut<HomeController>(
          () => HomeController(),
    );
    HomeBinding().dependencies();

    IndustryBinding().dependencies();

    ReportBinding().dependencies();

    PriceBinding().dependencies();

    SupportBinding().dependencies();
  }
}