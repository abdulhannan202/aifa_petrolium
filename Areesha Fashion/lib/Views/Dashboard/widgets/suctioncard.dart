import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import 'colorswidget.dart';

/// Section heading row
class SectionHeader extends StatelessWidget {
  final String title;
  final String actionText;

  const SectionHeader({
    super.key,
    required this.title,
    required this.actionText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: ConstFonts.textfont,
            fontSize: 16,
            fontWeight: FontWeight.w800,
            color: DashboardColors.textDark,
          ),
        ),
        Icon(Icons.arrow_right_outlined),
        // Text(
        //   actionText,
        //   style: const TextStyle(
        //     color: DashboardColors.accent,
        //     fontWeight: FontWeight.w700,
        //     fontSize: 12,
        //   ),
        // ),
      ],
    );
  }
}