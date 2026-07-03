import 'package:flutter/cupertino.dart';

class OverviewModel {
  final Color bgColor, iconBg, iconColor;
  final String number, title;
  final IconData icon;
  const OverviewModel({
    required this.bgColor,
    required this.iconBg,
    required this.iconColor,
    required this.number,
    required this.title,
    required this.icon,
  });
}