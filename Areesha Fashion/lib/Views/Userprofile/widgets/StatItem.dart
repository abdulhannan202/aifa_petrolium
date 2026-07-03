import 'package:flutter/material.dart';
import '../../../Constraints/Constfonts.dart';
import 'colorswidget.dart';

class StatItem extends StatelessWidget {
  final String value;
  final String label;

  const StatItem({super.key, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontFamily: ConstFonts.textfont,
            fontSize: 11,
            fontWeight: FontWeight.w800,
            color: ProfileColors.textDark,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: const TextStyle(
            fontFamily: ConstFonts.textfont,
            fontSize: 9,
            fontWeight: FontWeight.w600,
            color: ProfileColors.sectionLabel,
            letterSpacing: 0.6,
          ),
        ),
      ],
    );
  }
}