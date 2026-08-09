import 'package:get/get.dart';

import '../controller/splashController.dart';

class SplashBinding extends Bindings {
  @override
  void dependencies() {
    print('🔥 SPLASH BINDING CALLED');

    Get.put<SplashController>(
      SplashController(),
    );

    print('🔥 SPLASH CONTROLLER PUT');
  }
}