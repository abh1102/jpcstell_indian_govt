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
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 8,
        ),
        child: Row(
          children: [

            // --------------------------------------------
            // LEFT
            // --------------------------------------------
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    ticket.ticketId,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF253D79),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    ticket.title,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF343A40),
                    ),
                  ),

                  const SizedBox(height: 3),

                  Text(
                    ticket.date,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF8C949E),
                    ),
                  ),
                ],
              ),
            ),

            // --------------------------------------------
            // STATUS
            // --------------------------------------------
            Text(
              ticket.status,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: ticket.statusColor,
              ),
            ),

            const SizedBox(width: 4),

            const Icon(
              Icons.chevron_right_rounded,
              size: 15,
              color: Color(0xFFA0A7B0),
            ),
          ],
        ),
      ),
    );
  }
}
