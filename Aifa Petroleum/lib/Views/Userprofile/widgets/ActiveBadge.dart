
import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import 'colorswidget.dart';

class ActiveBadge extends StatelessWidget {
  final String text;

  const ActiveBadge({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: ProfileColors.activeBadgeBg,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontFamily: ConstFonts.textfont,
          fontSize: 9,
          fontWeight: FontWeight.w600,
          color: ProfileColors.activeBadgeText,
        ),
      ),
    );
  }
}