import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';
import '../userprofile.dart';
import '../models/Companydetails.dart';
import 'ActiveBadge.dart';
import 'RoundedIcon.dart';
import 'colorswidget.dart';

class CompanyDetailRow extends StatelessWidget {
  final CompanyDetail detail;
  final bool isLast;

  const CompanyDetailRow({
    super.key,
    required this.detail,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
          child: Row(
            children: [
              RoundedIcon(icon: detail.icon),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      detail.title,
                      style: const TextStyle(
                        fontFamily: ConstFonts.textfont,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: ProfileColors.textDark,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      detail.subtitle,
                      style: const TextStyle(
                        fontFamily: ConstFonts.textfont,
                        fontSize: 10,
                        color: ProfileColors.textMedium,
                      ),
                    ),
                  ],
                ),
              ),
              if (detail.badgeText != null)
                ActiveBadge(text: detail.badgeText!)
              else if (detail.hasArrow)
                const Icon(
                  Icons.chevron_right_rounded,
                  color: ProfileColors.sectionLabel,
                  size: 20,
                ),
            ],
          ),
        ),
        if (!isLast)
          const Divider(
            height: 1,
            indent: 55,
            color: ProfileColors.divider,
          ),
      ],
    );
  }
}