import 'package:flutter/material.dart';

import '../../widgets/empty_placeholder.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF8FAFF),
      body: EmptyPlaceholder(
        icon: Icons.home_rounded,
        title: 'Home',
        message: 'Your home feed will appear here.',
      ),
    );
  }
}
