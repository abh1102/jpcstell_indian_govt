import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class ProfileMenuItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isLogout;

  const ProfileMenuItem({
    super.key,
    required this.icon,
    required this.title,
    required this.onTap,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    final color = isLogout
        ? AppColors.danger
        : AppColors.profileIcon;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: SizedBox(
          height: 42,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
            ),
            child: Row(
              children: [

                // Icon
                Icon(
                  icon,
                  size: 17,
                  color: color,
                ),

                const SizedBox(width: 12),

                // Title
                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                      color: isLogout
                          ? AppColors.danger
                          : const Color(0xFF343A40),
                    ),
                  ),
                ),

                // Arrow
                if (!isLogout)
                  const Icon(
                    Icons.chevron_right_rounded,
                    size: 18,
                    color: AppColors.iconDisabled,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
