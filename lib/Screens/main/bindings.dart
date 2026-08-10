import 'package:get/get.dart';

import '../home/bindings/home_bindings.dart';
import '../home/controller/home_controller.dart';
import '../report/report_binding.dart';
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

    ReportBinding().dependencies();
  }
}