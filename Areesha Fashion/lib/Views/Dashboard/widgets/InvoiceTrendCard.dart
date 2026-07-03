// import 'package:fbrinvoices/Views/Dashboard/repo/repositry.dart';
// import 'package:fbrinvoices/Views/Dashboard/widgets/ChartPeriodToggle.dart';
// import 'package:fbrinvoices/Views/Dashboard/widgets/chartbar.dart';
// import 'package:fbrinvoices/Views/Dashboard/widgets/colorswidget.dart';
// import 'package:flutter/material.dart';
//
// import '../../../Constraints/Constfonts.dart';
//
// class InvoiceTrendCard extends StatelessWidget {
//   const InvoiceTrendCard({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final bars = DashboardRepository.chartBars();
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         color: DashboardColors.white,
//         borderRadius: BorderRadius.circular(28),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.04),
//             blurRadius: 12,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Header
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: const [
//                   Text(
//                     'Invoice Trend',
//                     style: TextStyle(
//                       fontFamily: ConstFonts.textfont,
//                       fontSize: 15,
//                       fontWeight: FontWeight.w800,
//                       color: DashboardColors.textDark,
//                     ),
//                   ),
//                   SizedBox(height: 4),
//                   Text(
//                     'Last 7 days',
//                     style: TextStyle(
//                       color: DashboardColors.textGrey,
//                       fontWeight: FontWeight.w500,
//                       fontFamily: ConstFonts.textfont,
//                       fontSize: 12,
//                     ),
//                   ),
//                 ],
//               ),
//               const ChartPeriodToggle(),
//             ],
//           ),
//           const SizedBox(height: 22),
//           // Bars
//           SizedBox(
//             height: 200,
//             child: Row(
//               children: [
//                 // Y Axis
//                 SizedBox(
//                   width: 35,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: const [
//                       Text(
//                         '50',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: DashboardColors.textGrey,
//                         ),
//                       ),
//                       Text(
//                         '40',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: DashboardColors.textGrey,
//                         ),
//                       ),
//                       Text(
//                         '30',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: DashboardColors.textGrey,
//                         ),
//                       ),
//                       Text(
//                         '20',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: DashboardColors.textGrey,
//                         ),
//                       ),
//                       Text(
//                         '10',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: DashboardColors.textGrey,
//                         ),
//                       ),
//                       Text(
//                         '0',
//                         style: TextStyle(
//                           fontSize: 10,
//                           color: DashboardColors.textGrey,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 const SizedBox(width: 8),
//
//                 // Chart
//                 Expanded(
//                   child: Stack(
//                     children: [
//                       // Grid Lines
//                       Column(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: List.generate(
//                           6,
//                               (_) => Container(
//                             height: 1,
//                             color: const Color(0xffE5E7EB),
//                           ),
//                         ),
//                       ),
//
//                       // Bars
//                       Row(
//                         crossAxisAlignment: CrossAxisAlignment.center,
//                         children: bars
//                             .map(
//                               (b) => Expanded(
//                                 flex: 12,
//                             child: ChartBar(data: b),
//                           ),
//                         )
//                             .toList(),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           const SizedBox(height: 18),
//           const Divider(height: 1, color: Color(0xffF3F4F6)),
//           const SizedBox(height: 14),
//           // Footer
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: const [
//               Text(
//                 'Total: 1,284 invoices',
//                 style: TextStyle(
//                   color: DashboardColors.textGrey,
//                   fontWeight: FontWeight.w700,
//                   fontSize: 13,
//                 ),
//               ),
//               Row(
//                 children: [
//                   Icon(Icons.arrow_upward_rounded,
//                       color: DashboardColors.green, size: 15),
//                   SizedBox(width: 2),
//                   Text(
//                     '12.4% vs last week',
//                     style: TextStyle(
//                       color: DashboardColors.green,
//                       fontWeight: FontWeight.w800,
//                       fontSize: 13,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }