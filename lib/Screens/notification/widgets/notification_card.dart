import 'package:flutter/material.dart';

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
        color: Colors.white,
        borderRadius: BorderRadius.circular(3),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFE7EBF0),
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
                        ? const Color(0xFFF1EDFF)
                        : const Color(0xFFF5F6F8),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.notifications_active_outlined,
                    size: 16,
                    color: unread
                        ? const Color(0xFF8064D8)
                        : const Color(0xFF9AA3AE),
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
                                color: const Color(0xFF252B33),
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
                                color: Color(0xFF1556D8),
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
                          color: Color(0xFF4E555D),
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        date,
                        style: const TextStyle(
                          fontSize: 10,
                          color: Color(0xFF8B929B),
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
                    color: Color(0xFF9AA3AE),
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
