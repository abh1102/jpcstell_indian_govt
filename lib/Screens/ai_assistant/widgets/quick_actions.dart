import 'package:flutter/material.dart';

import '../model/quick_action.dart';

class QuickActions extends StatelessWidget {
  final List<QuickAction> actions;
  final ValueChanged<QuickAction> onTap;

  const QuickActions({
    super.key,
    required this.actions,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 8,
      ),
      padding: const EdgeInsets.all(9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
          ),
        ],
      ),
      child: Column(
        children: actions.map((action) {
          return Padding(
            padding: const EdgeInsets.only(
              bottom: 5,
            ),
            child: GestureDetector(
              onTap: () => onTap(action),
              child: Container(
                height: 34,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF8FAFD),
                  borderRadius: BorderRadius.circular(17),
                  border: Border.all(
                    color: const Color(0xFFDCE5F2),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 22,
                      height: 22,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFEAF1FF),
                      ),
                      child: const Icon(
                        Icons.smart_toy_outlined,
                        size: 12,
                        color: Color(0xFF1858D9),
                      ),
                    ),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        action.text,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF31507F),
                        ),
                      ),
                    ),

                    const Icon(
                      Icons.chevron_right_rounded,
                      size: 15,
                      color: Color(0xFF9AA3AE),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
