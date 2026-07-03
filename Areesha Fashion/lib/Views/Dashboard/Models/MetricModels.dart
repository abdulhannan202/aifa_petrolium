
import 'dart:ui';

import 'package:flutter/material.dart';

class MetricModel {
  final Color color1, color2;
  final String title, value, percent;
  final IconData icon;
  const MetricModel({
    required this.color1,
    required this.color2,
    required this.title,
    required this.value,
    required this.percent,
    required this.icon,
  });
}