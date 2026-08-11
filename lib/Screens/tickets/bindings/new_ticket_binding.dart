import 'package:get/get.dart';

import '../controller/new_ticket_controller.dart';

class NewTicketBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<NewTicketController>(
      () => NewTicketController(),
    );
  }
}
