import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class ChatbotFloatingButton extends StatelessWidget {
  final VoidCallback onTap;

  const ChatbotFloatingButton({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 58,
        height: 58,
        decoration: BoxDecoration(
          color: AppColors.chatbot,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF071F62).withValues(alpha: 0.30),
              blurRadius: 14,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: const Icon(
          Icons.headset_mic_outlined,
          color: AppColors.white,
          size: 30,
        ),
      ),
    );
  }
}
