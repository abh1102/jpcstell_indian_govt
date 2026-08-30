import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../core/constants/app_colors.dart';
import '../controller/ai_assistant_controller.dart';
import '../widgets/message_bubble.dart';
import '../widgets/quick_actions.dart';

class JpcAiAssistantScreen extends GetView<AiAssistantController> {
  const JpcAiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bgLightCool,

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: AppColors.primaryDark,
        foregroundColor: AppColors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'JPC Assistant',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),

      // ============================================================
      // BODY
      // ============================================================
      body: Column(
        children: [

          // ========================================================
          // CHAT
          // ========================================================
          Expanded(
            child: Obx(
              () => ListView(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 10),
                children: [
                  for (final message in controller.messages)
                    MessageBubble(message: message),

                  // ================================================
                  // QUICK ACTIONS (show after bot messages)
                  // ================================================
                  if (controller.currentOptions.isNotEmpty)
                    QuickActions(
                      actions: controller.currentOptions,
                      onTap: controller.selectOption,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
