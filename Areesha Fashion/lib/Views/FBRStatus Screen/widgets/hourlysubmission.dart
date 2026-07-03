import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/colorsfbr.dart';
import 'package:flutter/material.dart';

class HourlySubmissionsCard extends StatelessWidget {
  const HourlySubmissionsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(

      padding: const EdgeInsets.fromLTRB(18, 18, 18, 18),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Hourly Submissions',
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w800,
                      color: FBRColors.textDark,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    'Today 6am – Now',
                    style: TextStyle(
                      fontSize: 12,
                      color: FBRColors.textGrey,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  // color: FBRColors.greenBg,
                  // borderRadius: BorderRadius.circular(12),
                ),
                // child: const Text(
                //   'Active',
                //   style: TextStyle(
                //     color: FBRColors.greenText,
                //     fontWeight: FontWeight.w700,
                //     fontSize: 13,
                //   ),
                // ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          // Mini bar chart preview
          SizedBox(
            //height: 48,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                _MiniBar(height: 40, color: FBRColors.primary),
                _MiniBar(height: 50, color: FBRColors.primary),
                _MiniBar(height: 64, color: FBRColors.primary),
                _MiniBar(height: 100, color: FBRColors.primary),
                _MiniBar(height: 55, color: FBRColors.primary),
                _MiniBar(height: 78, color: FBRColors.green),
                _MiniBar(height: 80, color: FBRColors.primary),
                _MiniBar(height: 90, color: FBRColors.primary),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniBar extends StatelessWidget {
  final double height;
  final Color color;

  const _MiniBar({required this.height, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 18,
      height: height,
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: 28,
          height: height * 0.5,
          decoration: BoxDecoration(
            color: color.withOpacity(0.5),
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
  }
}

