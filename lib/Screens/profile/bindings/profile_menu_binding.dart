import 'package:get/get.dart';

import '../controller/profile_menu_controller.dart';

class ProfileMenuBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProfileMenuController>(
      () => ProfileMenuController(),
    );
  }
}
