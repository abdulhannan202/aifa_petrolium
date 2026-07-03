import 'package:fbrinvoices/Views/Dashboard/Models/RecentActivity.dart';
import 'package:fbrinvoices/Views/Dashboard/Models/status.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/taxdistributionwidget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../Constraints/Constfonts.dart';
import '../../../Controller/invoice_trend.dart';
import '../Models/invoice_trend.dart';
import '../Models/invoicesmodeltaxdb.dart';
import '../Models/re.dart';
import 'Auradashboardwidget.dart';

// ─────────────────────────────────────────────
// APP COLORS
// ─────────────────────────────────────────────
class AppColors {
  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFFF0F4FF);
  static const textDark = Color(0xFF0D1B3E);
  static const textGrey = Color(0xFF8A94A6);
  static const green = Color(0xFF12B76A);
  static const orange = Color(0xFFF79009);
  static const red = Color(0xFFF04438);
  static const blue = Color(0xFF3B5BDB);
  static const blueLight = Color(0xFFEEF2FF);
  static const purple = Color(0xFF7C3AED);
}

enum ActivityStatus { approved, pending, failed, created }

class ActivityItem {
  final String invoiceId;
  final String title;
  final String subtitle;
  final String amount;
  final ActivityStatus status;

  const ActivityItem({
    required this.invoiceId,
    required this.title,
    required this.subtitle,
    required this.amount,
    required this.status,
  });
}

class ChartBarData {
  final String label;
  final double value;

  ChartBarData({
    required this.label,
    required this.value,
  });
}

class ChartBar extends StatelessWidget {
  final ChartBarData data;
  final double maxValue;

  const ChartBar({
    super.key,
    required this.data,
    required this.maxValue,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxBarHeight = constraints.maxHeight * 0.8;
        final barWidth = constraints.maxWidth * 0.5;
        final maxValueDouble = maxValue.toDouble();
        final ratio = maxValueDouble <= 0
            ? 0.0
            : data.value / maxValueDouble;
        return Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Container(
              width: barWidth.clamp(12.0, 30.0),
              height: (maxBarHeight * ratio).clamp(4.0, maxBarHeight),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: maxValue != null
                      ? [
                    AppColors.purple,
                    const Color(0xFF3B5BDB),
                  ]
                      : [
                    const Color(0xFF93ACFF),
                    const Color(0xFFBFCFFF),
                  ],
                ),
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              data.label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.w600,
                color: AppColors.textGrey,
              ),
            )
          ],
        );
      },
    );
  }
}

// ─────────────────────────────────────────────
// ACTIVITY STATUS ICON - FIXED COLORS
// ─────────────────────────────────────────────
class _ActivityIcon extends StatelessWidget {
  final ActivityStatus status;
  const _ActivityIcon({required this.status});

  @override
  Widget build(BuildContext context) {
    Color bg;
    Color iconColor;
    IconData icon;

    switch (status) {
      case ActivityStatus.approved:
      // Green for Approved
        bg = const Color(0xFFECFDF5);
        iconColor = AppColors.green;
        icon = Icons.check_rounded;
        break;
      case ActivityStatus.pending:
      // Red for Pending
        bg = const Color(0xFFFFF1F0);
        iconColor = AppColors.red;
        icon = Icons.access_time_rounded;
        break;
      case ActivityStatus.failed:
      // Orange for Failed
        bg = const Color(0xFFFFFBEB);
        iconColor = AppColors.orange;
        icon = Icons.close_rounded;
        break;
      case ActivityStatus.created:
      // Blue for Created
        bg = const Color(0xFFEEF2FF);
        iconColor = AppColors.blue;
        icon = Icons.receipt_long_outlined;
        break;
    }

    return Container(
      width: 42,
      height: 42,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Icon(icon, color: iconColor, size: 20),
    );
  }
}

// ─────────────────────────────────────────────
// RECENT ACTIVITY CARD
// ─────────────────────────────────────────────
// ─────────────────────────────────────────────
// RECENT ACTIVITY CARD
// ─────────────────────────────────────────────
class RecentActivityCard extends StatelessWidget {
  List<RecentData> recentlist;
  RecentActivityCard({
    required this.recentlist,
    super.key,
  });

  Color _amountColor(ActivityStatus status) {
    switch (status) {
      case ActivityStatus.approved:
        return AppColors.green;  // Green for Approved
      case ActivityStatus.pending:
        return AppColors.red;     // Red for Pending
      case ActivityStatus.failed:
        return AppColors.orange;  // Orange for Failed
      case ActivityStatus.created:
        return AppColors.blue;    // Blue for Created
    }
  }

  String formatDate(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return "";

    try {
      final date = DateTime.parse(dateStr);
      return DateFormat('dd MMM, yyyy').format(date);
    } catch (e) {
      return dateStr;
    }
  }

  @override
  Widget build(BuildContext context) {
    final items = recentlist.map((e) {
      // Map status from API to ActivityStatus enum
      ActivityStatus status;
      if (e.status == "APPROVED") {
        status = ActivityStatus.approved;
      } else if (e.status == "PENDING") {
        status = ActivityStatus.pending;
      } else if (e.status == "CREATED") {
        status = ActivityStatus.created;
      } else {
        status = ActivityStatus.failed;
      }

      return ActivityItem(
        invoiceId: '${e.invoiceNo}',
        // Updated title with WHITE color for status text using RichText
        title: 'INV-${e.invoiceNo} ',
        subtitle: formatDate(e.createdDate.toString()),
        amount: '${e.totalAmount}',
        status: status,
      );
    }).toList();

    return Column(
      children: [
        // ── Section Header ──
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Recent Activity',
                style: TextStyle(
                  fontFamily: ConstFonts.textfont,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textDark,
                  letterSpacing: -0.3,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // ── Items ──
        Container(
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(28),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            children: List.generate(items.length, (i) {
              final item = items[i];
              final isLast = i == items.length - 1;

              // Get status text based on enum
              String statusText = '';
              switch (item.status) {
                case ActivityStatus.approved:
                  statusText = 'APPROVED';
                  break;
                case ActivityStatus.pending:
                  statusText = 'PENDING';
                  break;
                case ActivityStatus.created:
                  statusText = 'CREATED';
                  break;
                case ActivityStatus.failed:
                  statusText = 'FAILED';
                  break;
              }

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 18, vertical: 16),
                    child: Row(
                      children: [
                        // Icon
                        _ActivityIcon(status: item.status),
                        const SizedBox(width: 14),
                        // Text with WHITE color for status
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text: 'INV-${item.invoiceId} ',
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textDark,
                                        height: 1.3,
                                      ),
                                    ),
                                    TextSpan(
                                      text: statusText,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.green, // WHITE color for status
                                        height: 1.3,
                                      ),
                                    ),
                                    const TextSpan(
                                      text: ' By FBR',
                                      style: TextStyle(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.textDark,
                                        height: 1.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                item.subtitle,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textGrey,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Amount with proper color
                        Text(
                          item.amount,
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                            color: _amountColor(item.status),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!isLast)
                    const Divider(
                      height: 1,
                      indent: 74,
                      endIndent: 18,
                      color: Color(0xFFF3F4F6),
                    ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}
// class RecentActivityCard extends StatelessWidget {
//   List<RecentData> recentlist;
//   RecentActivityCard({
//     required this.recentlist,
//     super.key,
//   });
//
//   Color _amountColor(ActivityStatus status) {
//     switch (status) {
//       case ActivityStatus.approved:
//         return AppColors.green;  // Green for Approved
//       case ActivityStatus.pending:
//         return AppColors.red;     // Red for Pending
//       case ActivityStatus.failed:
//         return AppColors.orange;  // Orange for Failed
//       case ActivityStatus.created:
//         return AppColors.blue;    // Blue for Created
//     }
//   }
//
//   String formatDate(String? dateStr) {
//     if (dateStr == null || dateStr.isEmpty) return "";
//
//     try {
//       final date = DateTime.parse(dateStr);
//       return DateFormat('dd MMM, yyyy').format(date);
//     } catch (e) {
//       return dateStr;
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final items = recentlist.map((e) {
//       // Map status from API to ActivityStatus enum
//       ActivityStatus status;
//       if (e.status == "APPROVED") {
//         status = ActivityStatus.approved;
//       } else if (e.status == "PENDING") {
//         status = ActivityStatus.pending;
//       } else if (e.status == "CREATED") {
//         status = ActivityStatus.created;
//       } else {
//         status = ActivityStatus.failed;
//       }
//
//       return ActivityItem(
//         invoiceId: '${e.invoiceNo}',
//         title: 'INV-${e.invoiceNo} ${e.status} By FBR',
//         subtitle: formatDate(e.createdDate.toString()),
//         amount: '${e.totalAmount}',
//         status: status,
//       );
//     }).toList();
//
//     return Column(
//       children: [
//         // ── Section Header ──
//         Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 2),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               const Text(
//                 'Recent Activity',
//                 style: TextStyle(
//                   fontFamily: ConstFonts.textfont,
//                   fontSize: 16,
//                   fontWeight: FontWeight.w800,
//                   color: AppColors.textDark,
//                   letterSpacing: -0.3,
//                 ),
//               ),
//             ],
//           ),
//         ),
//         const SizedBox(height: 14),
//
//         // ── Items ──
//         Container(
//           decoration: BoxDecoration(
//             color: AppColors.white,
//             borderRadius: BorderRadius.circular(28),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black.withOpacity(0.05),
//                 blurRadius: 16,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Column(
//             children: List.generate(items.length, (i) {
//               final item = items[i];
//               final isLast = i == items.length - 1;
//               return Column(
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                         horizontal: 18, vertical: 16),
//                     child: Row(
//                       children: [
//                         // Icon
//                         _ActivityIcon(status: item.status),
//                         const SizedBox(width: 14),
//                         // Text
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 item.title,
//                                 style: const TextStyle(
//                                   fontSize: 14,
//                                   fontWeight: FontWeight.w700,
//                                   color: AppColors.textDark,
//                                   height: 1.3,
//                                 ),
//                               ),
//                               const SizedBox(height: 3),
//                               Text(
//                                 item.subtitle,
//                                 style: const TextStyle(
//                                   fontSize: 12,
//                                   color: AppColors.textGrey,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         // Amount with proper color
//                         Text(
//                           item.amount,
//                           style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w800,
//                             color: _amountColor(item.status),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   if (!isLast)
//                     const Divider(
//                       height: 1,
//                       indent: 74,
//                       endIndent: 18,
//                       color: Color(0xFFF3F4F6),
//                     ),
//                 ],
//               );
//             }),
//           ),
//         ),
//       ],
//     );
//   }
// }

// ─────────────────────────────────────────────
// PREVIEW — wrap both in a scrollable screen
// ─────────────────────────────────────────────
class DashboardPreview extends StatelessWidget {
  final List<RecentData> recentlist;
  final String selectedFilter;
  final List<Invoice> invoices;

  const DashboardPreview({
    required this.recentlist,
    required this.invoices,
    required this.selectedFilter,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InvoiceTrendCard(
          selectedFilter: selectedFilter,
          invoices: invoices,
        ),
        const SizedBox(height: 8),
        const SizedBox(height: 14),
        RecentActivityCard(recentlist: recentlist),
        const SizedBox(height: 5),
      ],
    );
  }
}