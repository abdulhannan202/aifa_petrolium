// // custom_date_range_dialog.dart
// import 'package:fbrinvoices/Views/Dashboard/repo/fbrcountrepo.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
//
// import '../../../Controller/reportcontroller.dart';
// import '../Models/MetricModels.dart';
// import 'metricscard.dart';
//
// class CustomDateRangeDialog extends StatefulWidget {
//   final DateTime? initialFromDate;
//   final DateTime? initialToDate;
//   String ? reporttype;
//
//    CustomDateRangeDialog({
//     super.key,
//     this.initialFromDate,
//     this.initialToDate,
//     this.reporttype
//   });
//
//   @override
//   State<CustomDateRangeDialog> createState() => _CustomDateRangeDialogState();
// }
//
// class _CustomDateRangeDialogState extends State<CustomDateRangeDialog> {
//   late TextEditingController fromController;
//   late TextEditingController toController;
//   DateTime? fromDate;
//   DateTime? toDate;
//
//   String formatDate(DateTime d) {
//     return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     fromController = TextEditingController();
//     toController = TextEditingController();
//
//     if (widget.initialFromDate != null) {
//       fromDate = widget.initialFromDate;
//       fromController.text = formatDate(widget.initialFromDate!);
//     }
//     if (widget.initialToDate != null) {
//       toDate = widget.initialToDate;
//       toController.text = formatDate(widget.initialToDate!);
//     }
//   }
//
//   @override
//   void dispose() {
//     fromController.dispose();
//     toController.dispose();
//     super.dispose();
//   }
//   Future<void> pickDate(bool isFrom) async {
//     final picked = await showDatePicker(
//       context: context,
//       firstDate: DateTime(2020),
//       lastDate: DateTime.now(),
//       initialDate: DateTime.now(),
//       builder: (context, child) {
//         return Transform.scale(
//           scale: 0.75, // 85% size
//           child: child,
//         );
//       },
//     );
//
//     if (picked != null) {
//       setState(() {
//         if (isFrom) {
//           fromDate = picked;
//           fromController.text = formatDate(picked);
//         } else {
//           toDate = picked;
//           toController.text = formatDate(picked);
//         }
//       });
//     }
//   }
//   // Future<void> pickDate(bool isFrom) async {
//   //   final picked = await showDatePicker(
//   //
//   //     context: context,
//   //     firstDate: DateTime(2020),
//   //     lastDate: DateTime.now(),
//   //     initialDate: DateTime.now(),
//   //   );
//   //
//   //   if (picked != null) {
//   //     setState(() {
//   //       if (isFrom) {
//   //         fromDate = picked;
//   //         fromController.text = formatDate(picked);
//   //       } else {
//   //         toDate = picked;
//   //         toController.text = formatDate(picked);
//   //       }
//   //     });
//   //   }
//   // }
//
//   @override
//   Widget build(BuildContext context) {
//     final reportController = Provider.of<Fbrcountrepo>(context);
//     return Dialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(28),
//       ),
//       child: Padding(
//         padding: const EdgeInsets.all(22),
//         child: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             // HEADER
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text(
//                   "Select Date Range",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//                 InkWell(
//                   onTap: () {
//                     Navigator.pop(context);
//                   },
//                   child: const Icon(Icons.close),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 24),
//
//             // FROM DATE
//            Row(
//              children: [
//                Expanded(
//                  flex: 1,
//                  child: Padding(
//                    padding: const EdgeInsets.all(8.0),
//                    child: TextField(
//                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
//                      controller: fromController,
//                      readOnly: true,
//                      onTap: () => pickDate(true),
//                      decoration: InputDecoration(
//                        labelText: "Start Date",
//                        hintText: "Select start date",
//                        prefixIcon: const Icon(Icons.calendar_month),
//                        filled: true,
//                        fillColor: Colors.grey.shade100,
//                        border: OutlineInputBorder(
//                          borderRadius: BorderRadius.circular(16),
//                          borderSide: BorderSide.none,
//                        ),
//                      ),
//                    ),
//                  ),
//                ),
//
//
//                // TO DATE
//                Expanded(
//                  flex: 1,
//                  child: Padding(
//                    padding: const EdgeInsets.all(8.0),
//                    child: TextField(
//                      style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
//                      controller: toController,
//                      readOnly: true,
//                      onTap: () => pickDate(false),
//                      decoration: InputDecoration(
//                        labelText: "End Date",
//                        hintText: "Select end date",
//                        prefixIcon: const Icon(Icons.calendar_today),
//                        filled: true,
//                        fillColor: Colors.grey.shade100,
//                        border: OutlineInputBorder(
//                          borderRadius: BorderRadius.circular(16),
//                          borderSide: BorderSide.none,
//                        ),
//                      ),
//                    ),
//                  ),
//                ),
//                //const SizedBox(height: 28),
//
//              ],
//            ),
//              const SizedBox(height: 18),
//             // APPLY BUTTON
//             SizedBox(
//               width:150,
//               height: 32,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.blue,
//                   elevation: 0,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(5),
//                   ),
//                 ),
//
//                   onPressed: () async {
//                     if (fromDate == null || toDate == null) {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(
//                           content: Text("Please select both start and end dates"),
//                         ),
//                       );
//                       return;
//                     }
//
//                     final reportController =
//                     Provider.of<Fbrcountrepo>(context, listen: false);
//
//                     await reportController.getrecentactivity(
//                     );
//
//                     // Navigator.pop(context, {
//                     //   "from": fromDate!,
//                     //   "to": toDate!,
//                     // });
//
//                   // if (fromDate == null || toDate == null) {
//                   //   ScaffoldMessenger.of(context).showSnackBar(
//                   //     const SnackBar(
//                   //       content: Text("Please select both start and end dates"),
//                   //     ),
//                   //   );
//                   //   return;
//                   // }
//                   // Navigator.pop(context, {
//                   //   "from": fromDate!,
//                   //   "to": toDate!,
//                   // });
//                 },
//                 child: Center(
//                   child: const Text(
//                     "Apply Filter",
//                     maxLines: 1,
//                     style: TextStyle(
//
//                       color: Colors.white,
//                       fontSize: 15,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//             if(reportController.recent.isNotEmpty)...[
//               SizedBox(height: 5,),
//               SizedBox(
//                 height: widget.reporttype == "Invoice Summary"?400:150,
//                 child: Consumer<Fbrcountrepo>(
//                   builder: (context, stf, child) {
//                     final filteredData = stf.recent.where((item) {
//                       if (fromDate == null || toDate == null) return true;
//
//                       final invoiceDate = DateTime.parse(item.invoiceDate!);
//
//                       return !invoiceDate.isBefore(fromDate!) &&
//                           !invoiceDate.isAfter(toDate!);
//                     }).toList();
//                     if (widget.reporttype == "Top Buyers") {
//                       return SizedBox(
//                         height: 100,
//                         child: MetricCard(
//                           data: MetricModel(
//                             title: "TOP BUYER",
//                             value: stf.topBuyer,
//                             percent: "${stf.topBuyerInvoices} Invoices",
//                             icon: Icons.person,
//                             color1: Colors.orange,
//                             color2: Colors.deepOrange,
//                           ),
//                         ),
//                       );
//                     }
//                     else if (widget.reporttype == "Invoice Trends") {
//                       return Card(
//                         child: ListTile(
//                           leading: const Icon(Icons.show_chart),
//                           title: Text(" Total Number Trending Invices:${stf.topBuyerInvoices.toString() ?? ""}"),
//                           subtitle: Text(" Company Name: ${stf.topBuyer.toString() ?? ""}"),
//                         ),
//                       );
//                     }
//                     else if (widget.reporttype == "Tax Trends") {
//                       return MetricCard(
//                         data: MetricModel(
//                           title: "Tax Trends",
//                           value: stf.topBuyer.toString(),
//                           percent: "${stf.topBuyerInvoices} Top Invoices",
//                           icon: Icons.person,
//                           color1: Colors.orange,
//                           color2: Colors.deepOrange,
//                         ),
//                       );
//                     }
//                     else if (widget.reporttype == "Tax Collection") {
//                       return Card(
//                         child: ListTile(
//                           leading: const Icon(Icons.attach_money),
//                           title: Text(stf.totalTaxCollection.toString() ?? ""),
//                           subtitle: Text(
//                             "Invoice : ${stf.topBuyerInvoices.toString() ?? ''}",
//                           ),
//                           trailing: Text(
//                             "Tax: ${stf.totalTaxCollection ?? '0'}",
//                           ),
//                         ),
//                       );
//                     }
//                     else if (widget.reporttype == "Top Items") {
//                       return Card(
//                         child: ListTile(
//                           leading: const Icon(Icons.shopping_bag),
//                           title: Text(
//                             stf.topItem.toString() ?? '',
//                           ),
//                           subtitle: Text(
//                             stf.topItemQty.toString() ?? '',
//                           ),
//                         ),
//                       );
//                     }
//                     return ListView.builder(
//                       itemCount: filteredData.length,
//                       itemBuilder: (context, index) {
//                         final item = filteredData[index];
//
//                         return Card(
//                           child: ListTile(
//                             title: Text(item.invoiceNo ?? ""),
//                             subtitle: Text(item.customerName ?? ""),
//                             trailing: Text("Rs ${item.totalAmount ?? '0'}"),
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 ),
//               )
//               // SizedBox(
//               //   height: 200,
//               //   child: Consumer<Reportcontroller>(
//               //     builder: (context, stf, child) {
//               //       return ListView.builder(
//               //         itemCount: stf.data.length,
//               //         itemBuilder: (context, index) {
//               //           final filter = stf.data[index];
//               //           if(widget.reporttype=="Invoice Trend")...[
//               //           return Card(
//               //           child: ListTile(
//               //           title: Text(filter.status ?? ''),
//               //           subtitle: Text(
//               //           '${filter.documentType ?? ''} → ${filter.status ?? ''}',
//               //           ),
//               //           ),
//               //           );
//               //           ]
//               //
//               //         },
//               //       );
//               //     },
//               //   ),
//               // )
//             ]
//
//
//
//
//           ],
//         ),
//       ),
//     );
//   }
//   Widget _infoTile(IconData icon, String title, String value) {
//     return Row(
//       children: [
//         Icon(
//           icon,
//           size: 18,
//           color: Colors.grey,
//         ),
//         const SizedBox(width: 8),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 title,
//                 style: const TextStyle(
//                   color: Colors.grey,
//                   fontSize: 12,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 14,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
// // // custom_date_range_dialog.dart
// // import 'package:flutter/material.dart';
// //
// // class CustomDateRangeDialog extends StatefulWidget {
// //   final DateTime? initialFromDate;
// //   final DateTime? initialToDate;
// //
// //   const CustomDateRangeDialog({
// //     super.key,
// //     this.initialFromDate,
// //     this.initialToDate,
// //   });
// //
// //   @override
// //   State<CustomDateRangeDialog> createState() => _CustomDateRangeDialogState();
// // }
// //
// // class _CustomDateRangeDialogState extends State<CustomDateRangeDialog> {
// //   late TextEditingController fromController;
// //   late TextEditingController toController;
// //   DateTime? fromDate;
// //   DateTime? toDate;
// //
// //   String formatDate(DateTime d) {
// //     return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
// //   }
// //
// //   @override
// //   void initState() {
// //     super.initState();
// //     fromController = TextEditingController();
// //     toController = TextEditingController();
// //
// //     if (widget.initialFromDate != null) {
// //       fromDate = widget.initialFromDate;
// //       fromController.text = formatDate(widget.initialFromDate!);
// //     }
// //     if (widget.initialToDate != null) {
// //       toDate = widget.initialToDate;
// //       toController.text = formatDate(widget.initialToDate!);
// //     }
// //   }
// //
// //   @override
// //   void dispose() {
// //     fromController.dispose();
// //     toController.dispose();
// //     super.dispose();
// //   }
// //
// //   Future<void> pickDate(bool isFrom) async {
// //     final picked = await showDatePicker(
// //       context: context,
// //       firstDate: DateTime(2020),
// //       lastDate: DateTime.now(),
// //       initialDate: DateTime.now(),
// //     );
// //
// //     if (picked != null) {
// //       setState(() {
// //         if (isFrom) {
// //           fromDate = picked;
// //           fromController.text = formatDate(picked);
// //         } else {
// //           toDate = picked;
// //           toController.text = formatDate(picked);
// //         }
// //       });
// //     }
// //   }
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Dialog(
// //       shape: RoundedRectangleBorder(
// //         borderRadius: BorderRadius.circular(28),
// //       ),
// //       child: Padding(
// //         padding: const EdgeInsets.all(22),
// //         child: Column(
// //           mainAxisSize: MainAxisSize.min,
// //           children: [
// //             // HEADER
// //             Row(
// //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //               children: [
// //                 const Text(
// //                   "Select Date Range",
// //                   style: TextStyle(
// //                     fontSize: 18,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //                 InkWell(
// //                   onTap: () {
// //                     Navigator.pop(context);
// //                   },
// //                   child: const Icon(Icons.close),
// //                 ),
// //               ],
// //             ),
// //             const SizedBox(height: 24),
// //
// //             // FROM DATE
// //             TextField(
// //               controller: fromController,
// //               readOnly: true,
// //               onTap: () => pickDate(true),
// //               decoration: InputDecoration(
// //                 labelText: "Start Date",
// //                 hintText: "Select start date",
// //                 prefixIcon: const Icon(Icons.calendar_month),
// //                 filled: true,
// //                 fillColor: Colors.grey.shade100,
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(16),
// //                   borderSide: BorderSide.none,
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 18),
// //
// //             // TO DATE
// //             TextField(
// //               controller: toController,
// //               readOnly: true,
// //               onTap: () => pickDate(false),
// //               decoration: InputDecoration(
// //                 labelText: "End Date",
// //                 hintText: "Select end date",
// //                 prefixIcon: const Icon(Icons.calendar_today),
// //                 filled: true,
// //                 fillColor: Colors.grey.shade100,
// //                 border: OutlineInputBorder(
// //                   borderRadius: BorderRadius.circular(16),
// //                   borderSide: BorderSide.none,
// //                 ),
// //               ),
// //             ),
// //             const SizedBox(height: 28),
// //
// //             // APPLY BUTTON
// //             SizedBox(
// //               width: double.infinity,
// //               height: 52,
// //               child: ElevatedButton(
// //                 style: ElevatedButton.styleFrom(
// //                   backgroundColor: Colors.blue,
// //                   elevation: 0,
// //                   shape: RoundedRectangleBorder(
// //                     borderRadius: BorderRadius.circular(16),
// //                   ),
// //                 ),
// //                 onPressed: () {
// //                   if (fromDate == null || toDate == null) {
// //                     ScaffoldMessenger.of(context).showSnackBar(
// //                       const SnackBar(
// //                         content: Text("Please select both start and end dates"),
// //                       ),
// //                     );
// //                     return;
// //                   }
// //                   Navigator.pop(context, {
// //                     "from": fromDate!,
// //                     "to": toDate!,
// //                   });
// //                 },
// //                 child: const Text(
// //                   "Apply Filter",
// //                   style: TextStyle(
// //                     color: Colors.white,
// //                     fontSize: 15,
// //                     fontWeight: FontWeight.bold,
// //                   ),
// //                 ),
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }
// custom_date_range_dialog.dart
import 'package:fbrinvoices/Views/Dashboard/repo/fbrcountrepo.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../Controller/reportcontroller.dart';
import '../Models/MetricModels.dart';
import 'metricscard.dart';

class CustomDateRangeDialog extends StatefulWidget {
  final DateTime? initialFromDate;
  final DateTime? initialToDate;
  String? reporttype;

  CustomDateRangeDialog({
    super.key,
    this.initialFromDate,
    this.initialToDate,
    this.reporttype,
  });

  @override
  State<CustomDateRangeDialog> createState() => _CustomDateRangeDialogState();
}

class _CustomDateRangeDialogState extends State<CustomDateRangeDialog> {
  late TextEditingController fromController;
  late TextEditingController toController;
  DateTime? fromDate;
  DateTime? toDate;

  String formatDate(DateTime d) {
    return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
  }

  @override
  void initState() {
    super.initState();
    fromController = TextEditingController();
    toController = TextEditingController();

    if (widget.initialFromDate != null) {
      fromDate = widget.initialFromDate;
      fromController.text = formatDate(widget.initialFromDate!);
    }
    if (widget.initialToDate != null) {
      toDate = widget.initialToDate;
      toController.text = formatDate(widget.initialToDate!);
    }
  }

  @override
  void dispose() {
    fromController.dispose();
    toController.dispose();
    super.dispose();
  }

  Future<void> pickDate(bool isFrom) async {
    final picked = await showDatePicker(
      context: context,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
      initialDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: Color(0xFF4F46E5),
              onPrimary: Colors.white,
              surface: Colors.white,
              onSurface: Color(0xFF1E293B),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        if (isFrom) {
          fromDate = picked;
          fromController.text = formatDate(picked);
        } else {
          toDate = picked;
          toController.text = formatDate(picked);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final reportController = Provider.of<Fbrcountrepo>(context);
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
      ),
      elevation: 0,
      backgroundColor: Colors.white,
      child: Container(
        width: MediaQuery.of(context).size.width * 0.9,
        constraints: const BoxConstraints(
          maxWidth: 400,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF4F46E5),
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(24),
                  topRight: Radius.circular(24),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Row(
                    children: [
                      Icon(
                        Icons.calendar_today,
                        color: Colors.white,
                        size: 20,
                      ),
                      SizedBox(width: 12),
                      Text(
                        "Select Date Range",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: Colors.white,
                        size: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // BODY
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // FROM DATE
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.grey.shade200,
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: fromController,
                      readOnly: true,
                      onTap: () => pickDate(true),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E293B),
                      ),
                      decoration: InputDecoration(
                        labelText: "Start Date",
                        labelStyle: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                        prefixIcon: const Icon(
                          Icons.calendar_month,
                          color: Color(0xFF4F46E5),
                          size: 20,
                        ),
                        suffixIcon: fromDate != null
                            ? GestureDetector(
                          onTap: () {
                            setState(() {
                              fromDate = null;
                              fromController.clear();
                            });
                          },
                          child: const Icon(
                            Icons.clear,
                            size: 18,
                            color: Colors.grey,
                          ),
                        )
                            : null,
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // TO DATE
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.grey.shade200,
                        width: 1,
                      ),
                    ),
                    child: TextField(
                      controller: toController,
                      readOnly: true,
                      onTap: () => pickDate(false),
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF1E293B),
                      ),
                      decoration: InputDecoration(
                        labelText: "End Date",
                        labelStyle: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                        prefixIcon: const Icon(
                          Icons.calendar_today,
                          color: Color(0xFF4F46E5),
                          size: 20,
                        ),
                        suffixIcon: toDate != null
                            ? GestureDetector(
                          onTap: () {
                            setState(() {
                              toDate = null;
                              toController.clear();
                            });
                          },
                          child: const Icon(
                            Icons.clear,
                            size: 18,
                            color: Colors.grey,
                          ),
                        )
                            : null,
                        filled: true,
                        fillColor: Colors.grey.shade50,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // APPLY BUTTON
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF4F46E5),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        disabledBackgroundColor: Colors.grey.shade300,
                      ),
                      onPressed: () async {
                        if (fromDate == null || toDate == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                "Please select both start and end dates",
                                style: TextStyle(fontSize: 14),
                              ),
                              backgroundColor: Colors.red.shade600,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              margin: const EdgeInsets.all(16),
                            ),
                          );
                          return;
                        }

                        if (fromDate!.isAfter(toDate!)) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: const Text(
                                "Start date cannot be after end date",
                                style: TextStyle(fontSize: 14),
                              ),
                              backgroundColor: Colors.red.shade600,
                              behavior: SnackBarBehavior.floating,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              margin: const EdgeInsets.all(16),
                            ),
                          );
                          return;
                        }

                        final reportController =
                        Provider.of<Fbrcountrepo>(context, listen: false);

                        await reportController.getrecentactivity();

                        // Navigator.pop(context, {
                        //   "from": fromDate!,
                        //   "to": toDate!,
                        // });
                      },
                      child: const Text(
                        "Apply Filter",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  // RESULTS SECTION (if data exists)
                  if (reportController.recent.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    Divider(
                      color: Colors.grey.shade200,
                      height: 1,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      height: widget.reporttype == "Invoice Summary"
                          ? 350
                          : (widget.reporttype == "Top Buyers" ||
                          widget.reporttype == "Tax Trends"
                          ? 120
                          : 150),
                      child: Consumer<Fbrcountrepo>(
                        builder: (context, stf, child) {
                          final filteredData = stf.recent.where((item) {
                            if (fromDate == null || toDate == null) return true;

                            final invoiceDate = DateTime.parse(item.invoiceDate!);

                            return !invoiceDate.isBefore(fromDate!) &&
                                !invoiceDate.isAfter(toDate!);
                          }).toList();

                          if (widget.reporttype == "Top Buyers") {
                            return MetricCard(
                              data: MetricModel(
                                title: "TOP BUYER",
                                value: stf.topBuyer,
                                percent: "${stf.topBuyerInvoices} Invoices",
                                icon: Icons.person,
                                color1: Colors.orange,
                                color2: Colors.deepOrange,
                              ),
                            );
                          } else if (widget.reporttype == "Invoice Trends") {
                            return Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4F46E5).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.show_chart,
                                    color: Color(0xFF4F46E5),
                                  ),
                                ),
                                title: Text(
                                  "Total Trending Invoices: ${stf.topBuyerInvoices.toString() ?? "0"}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: Text(
                                  "Company Name: ${stf.topBuyer.toString() ?? "N/A"}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            );
                          } else if (widget.reporttype == "Tax Trends") {
                            return MetricCard(
                              data: MetricModel(
                                title: "Tax Trends",
                                value: stf.topBuyer.toString(),
                                percent: "${stf.topBuyerInvoices} Top Invoices",
                                icon: Icons.trending_up,
                                color1: Colors.orange,
                                color2: Colors.deepOrange,
                              ),
                            );
                          } else if (widget.reporttype == "Tax Collection") {
                            return Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.attach_money,
                                    color: Color(0xFF10B981),
                                  ),
                                ),
                                title: Text(
                                  "Total Tax Collection: Rs ${stf.totalTaxCollection.toString() ?? "0"}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: Text(
                                  "Total Invoices: ${stf.topBuyerInvoices.toString() ?? '0'}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            );
                          } else if (widget.reporttype == "Top Items") {
                            return Card(
                              elevation: 2,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: ListTile(
                                leading: Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF59E0B).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.shopping_bag,
                                    color: Color(0xFFF59E0B),
                                  ),
                                ),
                                title: Text(
                                  "Top Item: ${stf.topItem.toString() ?? 'N/A'}",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: Text(
                                  "Quantity: ${stf.topItemQty.toString() ?? '0'}",
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ),
                            );
                          }
                          return ListView.builder(
                            shrinkWrap: true,
                            physics: const BouncingScrollPhysics(),
                            itemCount: filteredData.length,
                            itemBuilder: (context, index) {
                              final item = filteredData[index];
                              return Card(
                                margin: const EdgeInsets.only(bottom: 8),
                                elevation: 1,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: ListTile(
                                  leading: Container(
                                    padding: const EdgeInsets.all(8),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF4F46E5).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      "${index + 1}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF4F46E5),
                                      ),
                                    ),
                                  ),
                                  title: Text(
                                    "Invoice No: ${item.invoiceNo ?? '0'}",
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w600,
                                      fontSize: 14,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Customer: ${item.customerName ?? '0'}",
                                    style: const TextStyle(fontSize: 12),
                                  ),
                                  trailing: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 10,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981).withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Text(
                                      "Rs ${item.totalAmount ?? '0'}",
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w600,
                                        fontSize: 12,
                                        color: Color(0xFF10B981),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}