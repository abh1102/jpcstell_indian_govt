import 'package:flutter/material.dart';

import '../../widgets/empty_placeholder.dart';

class SupportScreen extends StatelessWidget {
  const SupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF8FAFF),
      body: EmptyPlaceholder(
        icon: Icons.support_agent_rounded,
        title: 'Support',
        message: 'Our support team will appear here.',
      ),
    );
  }
}
