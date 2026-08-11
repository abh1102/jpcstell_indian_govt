import 'package:flutter/material.dart';

import '../model/chat_message.dart';

class MessageBubble extends StatelessWidget {
  final ChatMessage message;

  const MessageBubble({
    super.key,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          message.isBot ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: const BoxConstraints(
          maxWidth: 330,
        ),
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: message.isBot
              ? Colors.white
              : const Color(0xFF0D5CFF),
          borderRadius: BorderRadius.circular(10),
          boxShadow: message.isBot
              ? [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 6,
                  ),
                ]
              : null,
        ),
        child: Text(
          message.text,
          style: TextStyle(
            fontSize: 11,
            height: 1.35,
            color: message.isBot
                ? const Color(0xFF252B33)
                : Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
