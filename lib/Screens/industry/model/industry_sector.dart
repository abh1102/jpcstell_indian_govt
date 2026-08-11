import 'package:flutter/material.dart';

class IndustrySector {
  final String name;
  final String value;
  final String change;
  final bool isUp;
  final IconData icon;
  final Color color;

  const IndustrySector({
    required this.name,
    required this.value,
    required this.change,
    required this.isUp,
    required this.icon,
    required this.color,
  });
}
