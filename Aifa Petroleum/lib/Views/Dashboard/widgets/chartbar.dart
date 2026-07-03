//
//
// import 'package:flutter/cupertino.dart';
//
// import '../Models/chartbarmodel.dart';
// import 'colorswidget.dart';
//
// /// Single bar in the chart
// class ChartBar extends StatelessWidget {
//   final ChartBarModel data;
//   final double maxHeight;
//
//   const ChartBar({super.key, required this.data, this.maxHeight = 120});
//   final double maxValue = 50;
//   final double chartHeight = 140;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       mainAxisAlignment: MainAxisAlignment.end,
//       children: [
//         Container(
//           width: 389,
//
//
//         height: chartHeight,
//           decoration: BoxDecoration(
//             gradient: LinearGradient(
//               begin: Alignment.bottomCenter,
//               end: Alignment.topCenter,
//               colors: [data.color, data.color.withOpacity(0.4)],
//             ),
//             borderRadius: BorderRadius.circular(10),
//           ),
//         ),
//         const SizedBox(height: 10),
//         Text(
//           data.label,
//           style: const TextStyle(
//             color: DashboardColors.textGrey,
//             fontWeight: FontWeight.w600,
//             fontSize: 12,
//           ),
//         ),
//       ],
//     );
//   }
// }