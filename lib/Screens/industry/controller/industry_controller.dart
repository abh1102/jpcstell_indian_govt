import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../model/industry_sector.dart';

class IndustryController extends GetxController {
  // ----------------------------------------------------------
  // SUMMARY
  // ----------------------------------------------------------

  final summaryLabel = 'Total Crude Steel Production';
  final summaryValue = '1,234';
  final summaryUnit = 'Lakh MT';
  final summaryChange = '+2.5%';

  // ----------------------------------------------------------
  // SECTORS
  // ----------------------------------------------------------

  final sectors = <IndustrySector>[
    const IndustrySector(
      name: 'Crude Steel',
      value: '1,234 Lakh MT',
      change: '+2.5%',
      isUp: true,
      icon: Icons.factory_outlined,
      color: Color(0xFF1858D9),
    ),
    const IndustrySector(
      name: 'Finished Steel',
      value: '1,145 Lakh MT',
      change: '+3.1%',
      isUp: true,
      icon: Icons.architecture_outlined,
      color: Color(0xFF18A957),
    ),
    const IndustrySector(
      name: 'Pig Iron',
      value: '456 Lakh MT',
      change: '-1.2%',
      isUp: false,
      icon: Icons.science_outlined,
      color: Color(0xFFF28B20),
    ),
    const IndustrySector(
      name: 'Sponge Iron',
      value: '389 Lakh MT',
      change: '+0.8%',
      isUp: true,
      icon: Icons.engineering_outlined,
      color: Color(0xFF7B4FD8),
    ),
    const IndustrySector(
      name: 'Alloy Steel',
      value: '78 Lakh MT',
      change: '+4.2%',
      isUp: true,
      icon: Icons.construction_outlined,
      color: Color(0xFF0FA8A8),
    ),
    const IndustrySector(
      name: 'Stainless Steel',
      value: '52 Lakh MT',
      change: '+1.9%',
      isUp: true,
      icon: Icons.hardware_outlined,
      color: Color(0xFF3F51B5),
    ),
  ];
}
