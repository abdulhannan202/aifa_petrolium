import 'package:flutter/cupertino.dart';

class CompanyDetail {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool hasArrow;
  final String? badgeText;

  const CompanyDetail({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.hasArrow = false,
    this.badgeText,
  });
}