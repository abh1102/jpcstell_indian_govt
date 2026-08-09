import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  Timer? _timer;

  @override
  void onInit() {
    super.onInit();

    debugPrint('🔥🔥 SPLASH CONTROLLER STARTED');

    _timer = Timer(
      const Duration(seconds: 3),
          () {
        debugPrint('🔥🔥 TIMER FINISHED');
        debugPrint('🔥🔥 GOING TO LOGIN');

        Get.offAllNamed(
          AppRoutes.login,
        );
      },
    );
  }

  @override
  void onClose() {
    _timer?.cancel();

    debugPrint('🔥🔥 SPLASH CONTROLLER CLOSED');

    super.onClose();
  }
}