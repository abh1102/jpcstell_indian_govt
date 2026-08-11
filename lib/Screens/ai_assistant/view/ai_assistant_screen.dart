import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controller/ai_assistant_controller.dart';
import '../widgets/message_bubble.dart';
import '../widgets/quick_actions.dart';

class JpcAiAssistantScreen extends GetView<AiAssistantController> {
  const JpcAiAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),

      // ============================================================
      // APP BAR
      // ============================================================
      appBar: AppBar(
        backgroundColor: const Color(0xFF064E8C),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'JPC Assistant',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.fullscreen_rounded,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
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
                  // QUICK ACTIONS (only before any conversation)
                  // ================================================
                  if (controller.messages.length == 1)
                    QuickActions(
                      actions: controller.quickActions,
                      onTap: controller.selectQuickAction,
                    ),
                ],
              ),
            ),
          ),

          // ========================================================
          // MESSAGE INPUT
          // ========================================================
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(8, 7, 8, 7),
              color: Colors.white,
              child: Row(
                children: [

                  Expanded(
                    child: Container(
                      constraints: const BoxConstraints(
                        minHeight: 42,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F6F9),
                        borderRadius: BorderRadius.circular(21),
                        border: Border.all(
                          color: const Color(0xFFE2E6EB),
                        ),
                      ),
                      child: TextField(
                        controller: controller.messageController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => controller.sendMessage(),
                        style: const TextStyle(
                          fontSize: 12,
                        ),
                        decoration: const InputDecoration(
                          hintText: 'Type your question...',
                          hintStyle: TextStyle(
                            fontSize: 11,
                            color: Color(0xFF9AA3AE),
                          ),
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 11,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 7),

                  GestureDetector(
                    onTap: controller.sendMessage,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFF0D5CFF),
                      ),
                      child: const Icon(
                        Icons.send_rounded,
                        size: 18,
                        color: Colors.white,
                      ),
                    ),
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
