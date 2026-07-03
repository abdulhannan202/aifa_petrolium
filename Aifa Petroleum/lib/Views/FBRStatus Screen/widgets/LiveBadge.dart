import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/pulsingdot.dart';
import 'package:flutter/material.dart';

import 'colorsfbr.dart';

class LiveBadge extends StatelessWidget {
  const LiveBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      // decoration: BoxDecoration(
      //   color: FBRColors.liveBg,
      //   borderRadius: BorderRadius.circular(20),
      //   border: Border.all(color: FBRColors.green.withOpacity(0.3)),
      // ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children:  [
          // PulsingDot(),
          SizedBox(width: 6),
          // Text(
          //   'Live',
          //   style: TextStyle(
          //     color: FBRColors.liveText,
          //     fontWeight: FontWeight.w700,
          //     fontSize: 13,
          //   ),
          // ),
        ],
      ),
    );
  }
}