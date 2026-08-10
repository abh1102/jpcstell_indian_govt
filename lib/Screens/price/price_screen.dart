import 'package:flutter/material.dart';

import '../../widgets/empty_placeholder.dart';

class PriceScreen extends StatelessWidget {
  const PriceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF8FAFF),
      body: EmptyPlaceholder(
        icon: Icons.currency_rupee_rounded,
        title: 'Price',
        message: 'Live steel prices will appear here.',
      ),
    );
  }
}
