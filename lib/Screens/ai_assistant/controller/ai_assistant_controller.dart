import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/chat_message.dart';
import '../model/quick_action.dart';

class AiAssistantController extends GetxController {
  // ----------------------------------------------------------
  // INPUT
  // ----------------------------------------------------------

  final messageController = TextEditingController();

  // ----------------------------------------------------------
  // MESSAGES
  // ----------------------------------------------------------

  final messages = <ChatMessage>[
    ChatMessage(
      text: 'Hello! 👋\n\nWelcome to the Joint Plant Committee (JPC) — Ministry of Steel. How may I assist you today?',
      isBot: true,
    ),
  ].obs;

  // ----------------------------------------------------------
  // QUICK ACTIONS
  // ----------------------------------------------------------

  final quickActions = <QuickAction>[
    QuickAction(
      icon: Icons.factory_outlined,
      title: 'Steel Production Data',
    ),
    QuickAction(
      icon: Icons.location_on_outlined,
      title: 'Market Prices',
    ),
    QuickAction(
      icon: Icons.description_outlined,
      title: 'Reports & Publications',
    ),
    QuickAction(
      icon: Icons.workspace_premium_outlined,
      title: 'Subscription Details',
    ),
    QuickAction(
      icon: Icons.help_outline_rounded,
      title: 'Any Other Query',
    ),
  ];

  // ----------------------------------------------------------
  // SEND MESSAGE
  // ----------------------------------------------------------

  void sendMessage() {
    final text = messageController.text.trim();

    if (text.isEmpty) {
      return;
    }

    messages.add(
      ChatMessage(
        text: text,
        isBot: false,
      ),
    );

    messages.add(
      ChatMessage(
        text:
            'Thanks for your query! I can help you with JPC industry data, market prices, reports, subscriptions and more.',
        isBot: true,
      ),
    );

    messageController.clear();
  }

  // ----------------------------------------------------------
  // QUICK ACTION
  // ----------------------------------------------------------

  void selectQuickAction(String title) {
    messages.add(
      ChatMessage(
        text: title,
        isBot: false,
      ),
    );

    String response;

    switch (title) {
      case 'Steel Production Data':
        response =
            'Sure! I can help you find steel production data by country, company, product and period.';
        break;

      case 'Market Prices':
        response = 'I can help you with the latest steel and metal market prices.';
        break;

      case 'Reports & Publications':
        response = 'I can help you find JPC reports, statistics and publications.';
        break;

      case 'Subscription Details':
        response =
            'I can show your current subscription plan, validity and available features.';
        break;

      default:
        response = 'Sure! Please type your question and I will try to help you.';
    }

    messages.add(
      ChatMessage(
        text: response,
        isBot: true,
      ),
    );
  }

  // ----------------------------------------------------------
  // CLEANUP
  // ----------------------------------------------------------

  @override
  void onClose() {
    messageController.dispose();
    super.onClose();
  }
}
