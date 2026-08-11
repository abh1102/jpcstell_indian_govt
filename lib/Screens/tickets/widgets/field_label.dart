import 'package:flutter/material.dart';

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
            color: Color(0xFF303840),
          ),
        ),

        if (required)
          const Text(
            ' *',
            style: TextStyle(
              color: Colors.red,
              fontSize: 12,
            ),
          ),
      ],
    );
  }
}
