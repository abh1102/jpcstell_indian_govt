import 'package:flutter/material.dart';

class GovernmentFooter extends StatelessWidget {
  const GovernmentFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/Emblem_of_India.svg.png',
          width: 42,
          height: 50,
          fit: BoxFit.contain,
        ),

        const SizedBox(width: 8),

        const Text(
          'भारत सरकार  |  GOVERNMENT OF INDIA',
          style: TextStyle(
            color: Colors.white,
            fontSize: 13,
            fontWeight: FontWeight.w700,
            letterSpacing: .2,
          ),
        ),
      ],
    );
  }
}