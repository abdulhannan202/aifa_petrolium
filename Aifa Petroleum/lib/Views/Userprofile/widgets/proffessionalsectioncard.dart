import 'package:fbrinvoices/Views/Userprofile/widgets/proffessional%20sectionrow.dart';
import 'package:flutter/material.dart';

import '../userprofile.dart';
import 'Preferencesetting.dart';
import 'colorswidget.dart';

class PreferencesSectionCard extends StatelessWidget {
  final List<PreferenceSetting> settings;

  const PreferencesSectionCard({super.key, required this.settings});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: ProfileColors.cardBackground,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: List.generate(settings.length, (i) {
          return PreferenceRow(
            setting: settings[i],
            isLast: i == settings.length - 1,
          );
        }),
      ),
    );
  }
}