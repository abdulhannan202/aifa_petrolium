import 'package:flutter/material.dart';

import '../userprofile.dart';
import '../models/Companydetails.dart';
import 'colorswidget.dart';
import 'companydetailsrow.dart';

class CompanySectionCard extends StatelessWidget {
  final List<CompanyDetail> details;

  const CompanySectionCard({super.key, required this.details});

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
        children: List.generate(details.length, (i) {
          return CompanyDetailRow(
            detail: details[i],
            isLast: i == details.length - 1,
          );
        }),
      ),
    );
  }
}