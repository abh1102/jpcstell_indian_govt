import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';

class NotificationCard extends StatelessWidget {
  final String title;
  final String message;
  final String date;
  final bool unread;
  final VoidCallback onTap;

  const NotificationCard({
    super.key,
    required this.title,
    required this.message,
    required this.date,
    required this.unread,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 1),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(3),
        border: Border(
          bottom: BorderSide(
            color: AppColors.borderCard,
            width: 0.6,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 9,
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // =================================================
                // ICON
                // =================================================
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: unread
                        ? AppColors.surfaceUnread
                        : AppColors.surfaceRead,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_active_outlined,
                    size: 16,
                    color: unread
                        ? const Color(0xFF8064D8)
                        : AppColors.iconDisabled,
                  ),
                ),

                const SizedBox(width: 10),

                // =================================================
                // CONTENT
                // =================================================
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              title,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: unread
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: AppColors.textCard,
                              ),
                            ),
                          ),

                          if (unread)
                            Container(
                              width: 6,
                              height: 6,
                              margin: const EdgeInsets.only(
                                left: 6,
                                right: 3,
                              ),
                              decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.unreadDot,
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 2),

                      Text(
                        message,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 11,
                          height: 1.25,
                          color: AppColors.textSecondary,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 10,
                          color: AppColors.textTimestamp,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 5),

                // =================================================
                // CHEVRON
                // =================================================
                const Padding(
                  padding: EdgeInsets.only(top: 9),
                  child: Icon(
                    Icons.chevron_right_rounded,
                    size: 17,
                    color: AppColors.iconDisabled,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
