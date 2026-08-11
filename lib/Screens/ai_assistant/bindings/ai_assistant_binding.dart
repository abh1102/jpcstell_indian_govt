import 'package:get/get.dart';

import '../controller/ai_assistant_controller.dart';

class AiAssistantBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<AiAssistantController>(
      () => AiAssistantController(),
    );
  }
}
