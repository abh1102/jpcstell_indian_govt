import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class FieldLabel extends StatelessWidget {
  final String title;
  final bool required;

  const FieldLabel({
    super.key,
    required this.title,
    this.required = false,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
            color: AppColors.textTicket,
          ),
        ),

        if (required)
          const Text(
            ' *',
            style: TextStyle(
              color: AppColors.error,
              fontSize: 12,
            ),
          ),
      ],
    );
  }
}
