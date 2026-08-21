import 'package:get/get.dart';

import '../home/bindings/home_bindings.dart';
import '../home/controller/home_controller.dart';
// import '../industry/bindings/industry_binding.dart';
import '../profile/bindings/profile_menu_binding.dart';
import '../report/report_binding.dart';
import '../subscription/bindings/subscription_binding.dart';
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

    // IndustryBinding().dependencies();
    ProfileMenuBinding().dependencies();

    ReportBinding().dependencies();

    SubscriptionBinding().dependencies();

    SupportBinding().dependencies();
  }
}