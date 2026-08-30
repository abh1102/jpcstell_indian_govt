import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class PriorityButton extends StatelessWidget {
  final String title;
  final bool selected;
  final Color color;
  final VoidCallback onTap;

  const PriorityButton({
    super.key,
    required this.title,
    required this.selected,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 38,
          decoration: BoxDecoration(
            color: selected
                ? color.withValues(alpha: 0.10)
                : AppColors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected
                  ? color
                  : AppColors.borderDropdown,
            ),
          ),
          child: Center(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: selected
                    ? color
                    : AppColors.textHint,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
