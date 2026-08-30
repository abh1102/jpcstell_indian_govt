import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class PurposePickerSheet extends StatefulWidget {
  final String? selected;

  const PurposePickerSheet({super.key, this.selected});

  @override
  State<PurposePickerSheet> createState() => _PurposePickerSheetState();
}

class _PurposePickerSheetState extends State<PurposePickerSheet> {
  static const _purposes = <(String, IconData)>[
    ('Academic', Icons.school_outlined),
    ('Business', Icons.business_outlined),
    ('Government', Icons.account_balance_outlined),
    ('R and D', Icons.science_outlined),
    ('Journalist', Icons.newspaper_outlined),
  ];

  late String? _selected = widget.selected;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 16, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.borderInput,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            const SizedBox(height: 18),

            const Text(
              'Select Purpose',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.w700,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Why do you want to use JPC Steel?',
              style: TextStyle(
                fontSize: 15,
                color: AppColors.iconInput,
              ),
            ),

            const SizedBox(height: 16),

            for (var i = 0; i < _purposes.length; i++) ...[
              _purposeTile(_purposes[i].$1, _purposes[i].$2),

              if (i != _purposes.length - 1)
                const SizedBox(height: 6),
            ],

            const SizedBox(height: 18),

            // Done button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _selected == null
                    ? null
                    : () => Navigator.pop(context, _selected),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  disabledBackgroundColor: AppColors.primaryDisabled,
                  foregroundColor: AppColors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Done',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _purposeTile(String title, IconData icon) {
    final isSelected = _selected == title;

    return Material(
      color: isSelected ? AppColors.surfaceSelected : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => setState(() => _selected = title),
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 12,
          ),
          child: Row(
            children: [
              Icon(
                icon,
                size: 22,
                color: isSelected
                    ? AppColors.primary
                    : AppColors.iconInput,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    color: AppColors.textBody,
                    fontWeight: isSelected
                        ? FontWeight.w600
                        : FontWeight.w400,
                  ),
                ),
              ),

              if (isSelected)
                const Icon(
                  Icons.check_circle,
                  color: AppColors.primary,
                  size: 22,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
