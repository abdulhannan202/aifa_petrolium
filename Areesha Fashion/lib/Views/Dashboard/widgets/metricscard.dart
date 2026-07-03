

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show Colors, Icons;

import '../../../Constraints/Constfonts.dart';
import '../Models/MetricModels.dart';
class MetricCard extends StatelessWidget {
  final MetricModel data;

  const MetricCard({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [data.color1, data.color2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [


          // const SizedBox(width: 3),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    data.icon,
                    color: Colors.white,
                    size: 19,
                  ),
                ),
                Text(
                  data.title,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                // const SizedBox(height: 3),

                Text(
                  data.value,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),

                const SizedBox(height: 3),

                // Row(
                //   children: [
                //     const Icon(
                //       Icons.arrow_upward_rounded,
                //       color: Colors.white70,
                //       size: 14,
                //     ),
                //     const SizedBox(width: 4),
                //     Text(
                //       data.percent,
                //       style: const TextStyle(
                //         color: Colors.white70,
                //         fontSize: 12,
                //         fontWeight: FontWeight.w700,
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}