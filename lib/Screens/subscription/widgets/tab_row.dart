import 'package:flutter/material.dart';

import 'tab_item.dart';

class TabRow extends StatelessWidget {
  final int selectedIndex;
  final void Function(int) onTap;

  const TabRow({
    super.key,
    required this.selectedIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final tabWidth = screenWidth > 850
        ? 750.0
        : screenWidth - 32;

    return Container(
      width: tabWidth,
      height: 74,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: TabItem(
              title: 'Overview',
              isSelected: selectedIndex == 0,
              onTap: () => onTap(0),
            ),
          ),
          Expanded(
            child: TabItem(
              title: 'Plan',
              isSelected: selectedIndex == 1,
              onTap: () => onTap(1),
            ),
          ),
        ],
      ),
    );
  }
}
