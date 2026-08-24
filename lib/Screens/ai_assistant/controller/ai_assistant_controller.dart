import 'package:get/get.dart';

import '../model/chat_message.dart';
import '../model/quick_action.dart';

/// ------------------------------------------------------------------
/// Chat node — mirrors the JS chatFlow structure
/// ------------------------------------------------------------------
class _ChatNode {
  final String question;
  final List<QuickAction> options;

  const _ChatNode({required this.question, required this.options});
}

class AiAssistantController extends GetxController {
  // ----------------------------------------------------------
  // MESSAGES
  // ----------------------------------------------------------

  final messages = <ChatMessage>[
    const ChatMessage(
      text:
          'Welcome to the Joint Plant Committee (JPC) — Ministry of Steel. How may I assist you today?',
      isBot: true,
    ),
  ].obs;

  // ----------------------------------------------------------
  // CHAT FLOW (mirrors the JS chatFlow)
  // ----------------------------------------------------------

  final Map<String, _ChatNode> _chatFlow = const {
    'main': _ChatNode(
      question:
          'Welcome to the Joint Plant Committee (JPC) — Ministry of Steel. How may I assist you today?',
      options: [
        QuickAction(text: 'View Steel Data & Reports', next: 'steel_data'),
        QuickAction(
          text: 'About JPC',
          reply:
              'JPC is an attached office under the Ministry of Steel, Government of India. It collects, processes and disseminates data on the iron & steel industry.',
        ),
        QuickAction(
          text: 'Latest Notifications',
          reply:
              'You can check the latest circulars, notices and updates in the notifications section of the website.',
        ),
        QuickAction(text: 'Data Submission / Login Help', next: 'login_help'),
        QuickAction(text: 'Research & Publications', next: 'research'),
        QuickAction(text: 'Subscription Packages', next: 'subscription'),
        QuickAction(
          text: 'Contact / Support',
          reply:
              'You can reach JPC support through the Contact Us page or official communication channels.',
        ),
      ],
    ),
    'steel_data': _ChatNode(
      question: 'What kind of steel data are you looking for?',
      options: [
        QuickAction(
          text: 'Monthly Steel Production Data',
          reply:
              'Monthly production data includes crude steel, finished steel, and plant-wise output.',
        ),
        QuickAction(
          text: 'Annual Reports / Statistics',
          reply:
              'Annual statistical reports contain industry trends, production, consumption, and capacity analysis.',
        ),
        QuickAction(
          text: 'Import–Export Data',
          reply:
              'Import-export data covers volume and value of steel trade with country-wise distribution.',
        ),
        QuickAction(
          text: 'State-wise / Plant-wise Data',
          reply:
              'This includes production statistics categorized by plant and state.',
        ),
        QuickAction(
          text: 'Consumption Trends',
          reply:
              'Consumption trends show sector-wise steel usage patterns across infrastructure, construction, etc.',
        ),
      ],
    ),
    'login_help': _ChatNode(
      question: 'Please choose your requirement:',
      options: [
        QuickAction(
          text: 'Login to Data Submission Portal',
          reply:
              'Use your registered credentials on the official data submission portal.',
        ),
        QuickAction(
          text: 'Registration Guidance',
          reply:
              'You must register your plant or organization through the official registration form.',
        ),
        QuickAction(
          text: 'How to Submit Data Online',
          reply:
              'After login, select the reporting form, fill required fields and submit before due date.',
        ),
        QuickAction(
          text: 'Technical Help / Credentials Issue',
          reply:
              'If facing login issues, contact JPC technical support with your registered email.',
        ),
      ],
    ),
    'research': _ChatNode(
      question: 'How can we help you with research or publications?',
      options: [
        QuickAction(
          text: 'Request Historical Steel Data',
          reply:
              'Historical data can be requested through official channels or subscription packages.',
        ),
        QuickAction(
          text: 'Access Published Reports',
          reply:
              'Published reports are available under JPC publications and statistical reports.',
        ),
        QuickAction(
          text: 'View Industry Trends Summary',
          reply:
              'Industry summaries highlight growth, sector demand, and future projections.',
        ),
        QuickAction(
          text: 'Submit Data Request to JPC',
          reply:
              'You can formally request data by contacting JPC with purpose and required dataset.',
        ),
      ],
    ),
    'subscription': _ChatNode(
      question: "Please select what you'd like to do next:",
      options: [
        QuickAction(
          text: 'View Package Details & Pricing',
          reply:
              'Subscription packages provide access to detailed reports and data analytics.',
        ),
        QuickAction(
          text: 'Subscribe / Register for Plan',
          reply:
              'To subscribe, complete the registration form and select a suitable plan.',
        ),
        QuickAction(
          text: 'Talk to Support for Subscription',
          reply:
              'Contact JPC support team for plan guidance and institutional subscriptions.',
        ),
      ],
    ),
  };

  // ----------------------------------------------------------
  // CURRENT OPTIONS (reactive)
  // ----------------------------------------------------------

  final currentOptions = <QuickAction>[].obs;

  AiAssistantController() {
    _enterNode('main');
  }

  // ----------------------------------------------------------
  // SELECT OPTION
  // ----------------------------------------------------------

  void selectOption(QuickAction action) {
    // Show what the user clicked
    messages.add(ChatMessage(text: action.text, isBot: false));

    if (action.reply != null) {
      // Leaf — show reply then go back to main
      messages.add(ChatMessage(text: action.reply!, isBot: true));
      _enterNode('main');
    } else if (action.next != null && _chatFlow.containsKey(action.next)) {
      _enterNode(action.next!);
    }
  }

  // ----------------------------------------------------------
  // HELPERS
  // ----------------------------------------------------------

  void _enterNode(String nodeId) {
    final node = _chatFlow[nodeId];
    if (node != null) {
      messages.add(ChatMessage(text: node.question, isBot: true));
      currentOptions.value = node.options;
    }
  }
}
