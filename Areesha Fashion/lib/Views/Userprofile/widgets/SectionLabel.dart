import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import 'colorswidget.dart';

class SectionLabel extends StatelessWidget {
  final String title;

  const SectionLabel({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: ConstFonts.textfont,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: ProfileColors.sectionLabel,
          letterSpacing: 1,
        ),
      ),
    );
  }
}
