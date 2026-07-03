import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import 'colorswidget.dart';

class CompanyBadge extends StatelessWidget {
  final String name;

  const CompanyBadge({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: ProfileColors.companyBadgeBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFBFCFEA), width: 1),
      ),
      child: Text(
        name,
        style: const TextStyle(
          fontFamily: ConstFonts.headingfont,
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: ProfileColors.companyBadgeText,
        ),
      ),
    );
  }
}