import 'package:flutter/material.dart';

import '../../../core/constants/app_colors.dart';
import '../model/industry_sector.dart';

class IndustrySectorCard extends StatelessWidget {
  final IndustrySector sector;

  const IndustrySectorCard({
    super.key,
    required this.sector,
  });

  @override
  Widget build(BuildContext context) {
    final changeColor =
        sector.isUp ? AppColors.green : AppColors.error;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(10),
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

          // ------------------------------------------------
          // ICON
          // ------------------------------------------------
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: sector.color.withValues(alpha: 0.12),
            ),
            child: Icon(
              sector.icon,
              size: 17,
              color: sector.color,
            ),
          ),

          const SizedBox(height: 10),

          // ------------------------------------------------
          // NAME
          // ------------------------------------------------
          Text(
            sector.name,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textCard,
            ),
          ),

          const SizedBox(height: 4),

          // ------------------------------------------------
          // VALUE
          // ------------------------------------------------
          Text(
            sector.value,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: Color(0xFF202A39),
            ),
          ),

          const SizedBox(height: 6),

          // ------------------------------------------------
          // CHANGE CHIP
          // ------------------------------------------------
          Row(
            children: [
              Icon(
                sector.isUp
                    ? Icons.arrow_upward_rounded
                    : Icons.arrow_downward_rounded,
                size: 12,
                color: changeColor,
              ),

              const SizedBox(width: 2),

              Text(
                sector.change,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: changeColor,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
