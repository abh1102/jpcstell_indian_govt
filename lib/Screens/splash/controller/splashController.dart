import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:get/get.dart';

import '../../../app/services/storage_service.dart';
import '../../../routes/app_routes.dart';

class SplashController extends GetxController {
  Timer? _timer;

  final StorageService _storage = StorageService();

  @override
  void onInit() {
    super.onInit();

    debugPrint('🔥🔥 SPLASH CONTROLLER STARTED');

    _timer = Timer(
      const Duration(seconds: 3),
          () {
        _navigateUser();
      },
    );
  }

  void _navigateUser() {

    if (_storage.isLoggedIn) {
      Get.offAllNamed(AppRoutes.home);
    } else {

      Get.offAllNamed(AppRoutes.login);
    }
  }

  @override
  void onClose() {
    _timer?.cancel();
    super.onClose();
  }
}