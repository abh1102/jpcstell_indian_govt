import 'package:flutter/material.dart';

import '../model/city_price.dart';

class CityPriceRow extends StatelessWidget {
  final CityPrice data;

  const CityPriceRow({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 38,
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
      ),
      decoration: const BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: Color(0xFFE9EDF2),
            width: 0.5,
          ),
        ),
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              data.city,
              style: const TextStyle(
                fontSize: 11,
                color: Color(0xFF4B535D),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),

          Text(
            data.price,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: Color(0xFF343B45),
            ),
          ),

          const SizedBox(width: 15),

          const Icon(
            Icons.arrow_upward_rounded,
            size: 11,
            color: Color(0xFF18A957),
          ),

          const SizedBox(width: 2),

          Text(
            data.change,
            style: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: Color(0xFF18A957),
            ),
          ),
        ],
      ),
    );
  }
}
