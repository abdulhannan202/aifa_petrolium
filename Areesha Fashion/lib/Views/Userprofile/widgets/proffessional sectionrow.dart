import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import '../userprofile.dart';
import 'Preferencesetting.dart';
import 'RoundedIcon.dart';
import 'colorswidget.dart';

class PreferenceRow extends StatefulWidget {
  final PreferenceSetting setting;
  final bool isLast;

  const PreferenceRow({
    super.key,
    required this.setting,
    this.isLast = false,
  });

  @override
  State<PreferenceRow> createState() => _PreferenceRowState();
}

class _PreferenceRowState extends State<PreferenceRow> {
  late bool _isEnabled;

  @override
  void initState() {
    super.initState();
    _isEnabled = widget.setting.isEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Row(
            children: [
              RoundedIcon(icon: widget.setting.icon),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.setting.title,
                      style: const TextStyle(
                        fontFamily: ConstFonts.textfont,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: ProfileColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      widget.setting.subtitle,
                      style: const TextStyle(
                        fontFamily: ConstFonts.textfont,
                        fontSize: 10,
                        color: ProfileColors.textMedium,
                      ),
                    ),
                  ],
                ),
              ),
              Transform.scale(
                scale: 0.85,
                child: Switch(
                  value: _isEnabled,
                  onChanged: (val) => setState(() => _isEnabled = val),
                  activeColor: Colors.white,
                  activeTrackColor: ProfileColors.toggleActive,
                  inactiveThumbColor: Colors.white,
                  inactiveTrackColor: const Color(0xFFDDE3F0),
                ),
              ),
            ],
          ),
        ),
        if (!widget.isLast)
          const Divider(
            height: 1,
            indent: 55,
            color: ProfileColors.divider,
          ),
      ],
    );
  }
}