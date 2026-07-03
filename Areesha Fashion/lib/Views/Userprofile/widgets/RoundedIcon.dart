import 'package:flutter/cupertino.dart';

import 'colorswidget.dart';

class RoundedIcon extends StatelessWidget {
  final IconData icon;

  const RoundedIcon({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 34,
      height: 34,
      decoration: BoxDecoration(
        color: ProfileColors.iconBg,
        borderRadius: BorderRadius.circular(9),
      ),
      child: Icon(icon, color: ProfileColors.iconColor, size: 18),
    );
  }
}