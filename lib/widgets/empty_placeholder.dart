import 'package:flutter/material.dart';

import '../core/constants/app_colors.dart';

class EmptyPlaceholder extends StatelessWidget {
  final IconData icon;
  final String title;
  final String message;

  const EmptyPlaceholder({
    super.key,
    required this.icon,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            Container(
              width: 96,
              height: 96,

              decoration: const BoxDecoration(
                color: AppColors.surfaceSelected,
                shape: BoxShape.circle,
              ),

              child: Icon(
                icon,
                size: 44,
                color: AppColors.primary,
              ),
            ),

            const SizedBox(height: 22),

            Text(
              title,
              style: const TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.iconInput,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
