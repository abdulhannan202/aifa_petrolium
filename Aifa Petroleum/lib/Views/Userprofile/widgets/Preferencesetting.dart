import 'package:flutter/material.dart';

class PreferenceSetting {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isEnabled;

  const PreferenceSetting({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isEnabled,
  });
}