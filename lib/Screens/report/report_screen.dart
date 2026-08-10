import 'package:flutter/material.dart';

import '../../widgets/empty_placeholder.dart';

class ReportScreen extends StatelessWidget {
  const ReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF8FAFF),
      body: EmptyPlaceholder(
        icon: Icons.description_rounded,
        title: 'Report',
        message: 'Your reports will appear here.',
      ),
    );
  }
}
