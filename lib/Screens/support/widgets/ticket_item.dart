import 'package:flutter/material.dart';

import '../model/ticket_model.dart';

class TicketItem extends StatelessWidget {
  final TicketModel ticket;
  final VoidCallback onTap;

  const TicketItem({
    super.key,
    required this.ticket,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFE6EAF0)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── TOP ROW: Ticket ID + Status ──
            Row(
              children: [
                Text(
                  ticket.ticketId,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF253D79),
                  ),
                ),

                const Spacer(),

                // Status badge
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: ticket.statusColor.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    ticket.status,
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: ticket.statusColor,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ── TITLE ──
            Text(
              ticket.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF20242A),
                height: 1.3,
              ),
            ),

            const SizedBox(height: 8),

            // ── BOTTOM ROW: Category + Date ──
            Row(
              children: [
                if (ticket.category.isNotEmpty) ...[
                  Icon(
                    Icons.label_outline_rounded,
                    size: 13,
                    color: Colors.grey.shade500,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    ticket.category,
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(width: 12),
                ],

                Icon(
                  Icons.calendar_today_outlined,
                  size: 12,
                  color: Colors.grey.shade400,
                ),
                const SizedBox(width: 3),
                Text(
                  ticket.date,
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                  ),
                ),

                const Spacer(),

                // Icon(
                //   Icons.chevron_right_rounded,
                //   size: 18,
                //   color: Colors.grey.shade400,
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
