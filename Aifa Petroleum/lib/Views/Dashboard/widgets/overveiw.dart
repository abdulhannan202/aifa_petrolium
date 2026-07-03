import 'package:fbrinvoices/Views/Dashboard/Models/Overveiwmodel.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/colorswidget.dart';
import 'package:flutter/material.dart';
class OverviewCard extends StatelessWidget {
  final OverviewModel data;

  const OverviewCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 130,
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: data.bgColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: data.iconColor.withOpacity(0.15),
        ),
        boxShadow: [
          BoxShadow(
            color: data.iconColor.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: BoxDecoration(
              color: data.iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(
              data.icon,
              color: data.iconColor,
              size: 20,
            ),
          ),

          const SizedBox(height: 5),

          Text(
            data.number.toString(),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: data.iconColor,
              fontSize: 18,
              fontWeight: FontWeight.w800,
            ),
          ),

          const SizedBox(height: 2),

          Text(
            data.title,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: DashboardColors.textGrey,
              fontWeight: FontWeight.w700,
              fontSize: 11,
              letterSpacing: 0.8,
            ),
          ),
        ],
      ),
    );
  }
}