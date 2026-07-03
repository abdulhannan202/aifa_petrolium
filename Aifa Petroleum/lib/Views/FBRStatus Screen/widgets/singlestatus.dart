import 'package:fbrinvoices/Views/FBRStatus%20Screen/models/statuscard.dart';
import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/colorsfbr.dart';
import 'package:flutter/material.dart';

class StatusCard extends StatelessWidget {
  final StatusCardModel data;

  const StatusCard({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: const EdgeInsets.all(5),
      decoration: BoxDecoration(
        color: FBRColors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon circle
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: data.iconBg,
              shape: BoxShape.circle,
            ),
            child: Icon(data.icon, color: data.iconColor, size: 20),
          ),
          const SizedBox(height: 12),
          Text(
            data.number,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: FBRColors.textDark,
              height: 1,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            data.label,
            style: const TextStyle(
              fontSize: 10,
              color: FBRColors.textGrey,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          // Percent badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: data.percentBg,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (data.percentUp)
                  Icon(Icons.arrow_upward_rounded,
                      size: 12, color: data.percentColor),
                // Text(
                //   data.percent,
                //   style: TextStyle(
                //     fontSize: 12,
                //     fontWeight: FontWeight.w700,
                //     color: data.percentColor,
                //   ),
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
