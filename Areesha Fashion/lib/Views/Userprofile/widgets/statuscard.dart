import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../userprofile.dart';
import '../models/userProfile.dart';
import 'StatDivider.dart';
import 'StatItem.dart';
import 'colorswidget.dart';

class StatsCard extends StatelessWidget {
  final UserProfile profile;

  const StatsCard({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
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
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          StatItem(
            value: profile.totalInvoices.toString().replaceAllMapped(
              RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
                  (m) => '${m[1]},',
            ),
            label: 'INVOICES',
          ),
          const StatDivider(),
          StatItem(value: profile.revenue, label: 'REVENUE'),
          const StatDivider(),
          StatItem(value: profile.fbrRate, label: 'FBR RATE'),
        ],
      ),
    );
  }
}