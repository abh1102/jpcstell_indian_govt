import 'package:get/get.dart';

import 'verify_otp_controller.dart';


class VerifyOtpBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(
      VerifyOtpController(),
      permanent: false,
    );
  }
}