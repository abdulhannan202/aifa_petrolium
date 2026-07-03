import 'package:flutter/material.dart' show Color, IconData;

class StatusCardModel {
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String number;
  final String label;
  // final String percent;
  final Color percentColor;
  final Color percentBg;
  final bool percentUp;

  const StatusCardModel({
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.number,
    required this.label,
    // required this.percent,
    required this.percentColor,
    required this.percentBg,
    this.percentUp = true,
  });
}