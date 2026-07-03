import 'package:flutter/material.dart';

import 'colorswidget.dart';

class StatDivider extends StatelessWidget {
  const StatDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 1,
      height: 30,
      color: ProfileColors.statsDivider,
    );
  }
}