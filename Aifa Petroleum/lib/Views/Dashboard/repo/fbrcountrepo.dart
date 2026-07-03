// import 'dart:convert';
//
// import 'package:fbrinvoices/Core/Endpoints.dart';
// import 'package:fbrinvoices/Views/Dashboard/Models/RecentActivity.dart';
// import 'package:fbrinvoices/Views/Dashboard/Models/status.dart';
// import 'package:flutter/cupertino.dart';
//
// import '../../../Core/Apicalls.dart';
// import '../Models/Dashboardkeycount.dart';
// import '../Models/invoicesmodeltaxdb.dart';
//
// class Fbrcountrepo extends ChangeNotifier {
//   InvoiceData? count;
//   InvoiceSummaryData? summary;
//   StatusData? statuscount;
//   int approved =0;
//   int created=0;
//   int pending =0;
//   List<RecentData> recent = [];
//   String topBuyer = "-";
//   int topBuyerInvoices = 0;
//
//   double totalTaxCollection = 0;
//
//   String topItem = "-";
//   int topItemQty = 0;
//   get invoiceSummary => null;
//   void calculateDashboardStats() {
//     if (recent == null || recent!.isEmpty) {
//       topBuyer = "-";
//       topBuyerInvoices = 0;
//       totalTaxCollection = 0;
//
//       notifyListeners();
//       return;
//     }
//
//     // ==========================
//     // TOP BUYER
//     // ==========================
//     Map<String, int> buyerCount = {};
//
//     // ==========================
//     // TOTAL TAX COLLECTION
//     // ==========================
//     double taxTotal = 0;
//
//     for (var invoice in recent!) {
//       // Buyer Count
//       final customer =
//           invoice.customerName?.trim() ?? invoice.customer?.trim() ?? "Unknown";
//
//       buyerCount[customer] = (buyerCount[customer] ?? 0) + 1;
//
//       // Tax Total
//       taxTotal +=
//           double.tryParse(invoice.salesTax?.toString() ?? "0") ?? 0;
//     }
//
//     // Find Top Buyer
//     String buyer = "-";
//     int maxInvoices = 0;
//
//     buyerCount.forEach((customer, count) {
//       if (count > maxInvoices) {
//         maxInvoices = count;
//         buyer = customer;
//       }
//     });
//
//     topBuyer = buyer;
//     topBuyerInvoices = maxInvoices;
//
//     totalTaxCollection = taxTotal;
//
//     notifyListeners();
//   }
//   void clearData() {
//     recent.clear();
//     notifyListeners();
//   }
//   Future<Dashboardfbrcount?> fbrcounts(
//       String fromdate,
//       String todate,
//
//       ) async {
//     try {
//       final body = {
//         "p_operation": 1,
//         "p_from_date": fromdate,
//         "p_to_date": todate,
//       };
//
//       final result = await ApiCalls.post(
//         url: Endpoints.fbrcounturl,
//         body: body,
//       );
//
//       if (result['status'] == "success") {
//         Dashboardfbrcount abc = Dashboardfbrcount.fromJson(result);
//
//         count = abc.data;
//
//         // if (istrue &&
//         //     int.tryParse(abc.data?.totalFbrInvoices.toString() ?? "0") == 0) {
//         //   print("Calling Metrics API");
//         //   await matricscounts();
//         // }
//
//         notifyListeners();
//         return abc;
//       }
//     } catch (e) {
//       print("error: $e");
//     }
//
//     return null;
//   }
//   Future<Dashboardfbrcount?> matricscounts() async {
//     try {
//       final url =
//           '${Endpoints.fbrcounturl}';
//
//       print('URL: $url');
//       final body = {
//         "p_operation": 1
//       };
//       print("Whats the body is passing currently $body");
//       final result = await ApiCalls.post(
//           url: url,
//
//           body: body
//       );
//       print("result from api ${result}");
//       if (result['status'] == "success") {
//         Dashboardfbrcount abc =
//         Dashboardfbrcount.fromJson(result);
//         print("reciving data in api :::: $abc");
//         count = abc.data;
//
//         notifyListeners(); // 🔥 UI update
//         return abc;
//       }
//     } catch (e) {
//       print("error: $e");
//     }
//
//     return null;
//   }
//
//   Future<void> getInvoiceSummary() async {
//
//     try {
//
//       final result = await ApiCalls.simpleget(
//         url: Endpoints.invoiceSummaryUrl,
//       );
//
//       print("RESULT for getInvoices => $result");
//
//       if (result != null && result['success'] == true) {
//
//         InvoiceSummaryModel model =
//         InvoiceSummaryModel.fromJson(result);
//
//         summary = model.data;
//
//         print("SUMMARY => ${summary?.salesTax}");
//
//         notifyListeners();
//       }
//
//     } catch (e) {
//
//       print("ERROR => $e");
//     }
//   }
//   Future<void> getStatusCount() async {
//
//     try {
//      final body= {
//        "p_operation": 1
//      };
//       final result = await ApiCalls.post(
//         url: Endpoints.statuscounturl,
//         body: body
//       );
//
//       print("RESULT for get app counts  => $result");
//
//       if (result['status'] == "success") {
//         final List<dynamic> invoices = result['data'];
//
//         print("Total Records Received: ${invoices.length}");
//
//         final approvedInvoices = invoices
//             .where((e) =>
//         (e['status'] ?? '').toString().toUpperCase() == 'APPROVED')
//             .map((e) => e['invoice_id'])
//             .toSet();
//
//         approved = approvedInvoices.length;
//
//         pending = invoices
//             .where((e) =>
//         (e['status'] ?? '').toString().toUpperCase() == 'PENDING')
//             .map((e) => e['invoice_id'])
//             .toSet()
//             .length;
//
//         created = invoices
//             .where((e) =>
//         (e['status'] ?? '').toString().toUpperCase() == 'CREATED')
//             .map((e) => e['invoice_id'])
//             .toSet()
//             .length;
//
//         print("Approved: $approved");
//         print("Pending: $pending");
//         print("Created: $created");
//         print("Total Count: ${approved + pending + created}");
//
//         notifyListeners();
//       }
//
//     } catch (e) {
//
//       print("ERROR => $e");
//     }
//   }
//   Future<void> getrecentactivity() async {
//     try {
//       final body = {
//         "p_operation": 1,
//       };
//
//       final result = await ApiCalls.post(
//         url: Endpoints.recentactivityurl,
//         body: body,
//       );
//
//       if (result != null && result['status'] == 'success') {
//
//         RecentActivity model =
//         RecentActivity.fromJson(result);
//
//         recent = model.data ?? [];
//
//         print("Recent Records: ${recent.length}");
//
//         calculateDashboardStats();
//
//       }
//     } catch (e) {
//       print("ERROR => $e");
//     }
//   }
//
// }
// lib/Views/Dashboard/repo/repositry.dart
import 'package:flutter/material.dart';
import '../../../Core/Apicalls.dart';
import '../../../Core/Endpoints.dart';
import '../Models/Dashboardkeycount.dart';
import '../Models/RecentActivity.dart';
import '../Models/invoicesmodeltaxdb.dart';
import '../Models/re.dart';
// import '../Models/invoicesummary.dart';

class Fbrcountrepo extends ChangeNotifier {
  InvoiceData? count;
  InvoiceSummaryData? summary;
  int approved = 0;
  int created = 0;
  int pending = 0;
  List<RecentData> recent = [];
  List<RecentData> recent2 = [];
  String topBuyer = "-";
  int topBuyerInvoices = 0;
  double totalTaxCollection = 0;
  String topItem = "-";
  int topItemQty = 0;
  void calculateDashboardStats() {
    if (recent.isEmpty) {
      topBuyer = "-";
      topBuyerInvoices = 0;
      totalTaxCollection = 0;

      topItem = "-";
      topItemQty = 0;

      notifyListeners();
      return;
    }

    Map<String, int> buyerCount = {};
    Map<String, int> productCount = {};

    double taxTotal = 0;

    for (var invoice in recent) {

      // ----------------------
      // Buyer Count
      // ----------------------
      final customer =
          invoice.customerName?.trim() ??
              invoice.customer?.trim() ??
              "Unknown";

      buyerCount[customer] =
          (buyerCount[customer] ?? 0) + 1;

      // ----------------------
      // Product Count
      // ----------------------
      final product =
          invoice.productName?.trim() ?? "Unknown Product";

      final qty =
          int.tryParse(invoice.qty?.toString() ?? "0") ?? 0;

      productCount[product] =
          (productCount[product] ?? 0) + qty;

      // ----------------------
      // Tax Total
      // ----------------------
      taxTotal +=
          double.tryParse(
            invoice.salesTax?.toString() ?? "0",
          ) ??
              0;
    }

    // ======================
    // Top Buyer
    // ======================
    String buyer = "-";
    int maxInvoices = 0;

    buyerCount.forEach((customer, count) {
      if (count > maxInvoices) {
        maxInvoices = count;
        buyer = customer;
      }
    });

    // ======================
    // Top Item
    // ======================
    String item = "-";
    int maxQty = 0;

    productCount.forEach((product, qty) {
      if (qty > maxQty) {
        maxQty = qty;
        item = product;
      }
    });

    topBuyer = buyer;
    topBuyerInvoices = maxInvoices;

    topItem = item;
    topItemQty = maxQty;

    totalTaxCollection = taxTotal;

    print("Top Buyer: $topBuyer");
    print("Top Buyer Invoices: $topBuyerInvoices");

    print("Top Item: $topItem");
    print("Top Item Qty: $topItemQty");

    print("Total Tax Collection: $totalTaxCollection");

    notifyListeners();
  }
  // void calculateDashboardStats() {
  //   if (recent.isEmpty) {
  //     topBuyer = "-";
  //     topBuyerInvoices = 0;
  //     totalTaxCollection = 0;
  //     notifyListeners();
  //     return;
  //   }
  //
  //   Map<String, int> buyerCount = {};
  //   double taxTotal = 0;
  //
  //   for (var invoice in recent) {
  //     final customer = invoice.customerName?.trim() ??
  //         invoice.customer?.trim() ??
  //         "Unknown";
  //
  //     buyerCount[customer] = (buyerCount[customer] ?? 0) + 1;
  //
  //     taxTotal += double.tryParse(invoice.salesTax?.toString() ?? "0") ?? 0;
  //   }
  //
  //   String buyer = "-";
  //   int maxInvoices = 0;
  //
  //   buyerCount.forEach((customer, count) {
  //     if (count > maxInvoices) {
  //       maxInvoices = count;
  //       buyer = customer;
  //     }
  //   });
  //
  //   topBuyer = buyer;
  //   topBuyerInvoices = maxInvoices;
  //   totalTaxCollection = taxTotal;
  //
  //   notifyListeners();
  // }

  void clearData() {
    recent.clear();
    notifyListeners();
  }

  Future<Dashboardfbrcount?> fbrcounts(String fromdate, String todate) async {
    try {
      final body = {
        "p_operation": 1,
        "p_from_date": fromdate,
        "p_to_date": todate,
      };

      final result = await ApiCalls.post(
        url: Endpoints.fbrcounturl,
        body: body,
      );

      print("FBR Counts Response: $result");

      if (result['status'] == "success") {
        Dashboardfbrcount abc = Dashboardfbrcount.fromJson(result);
        // RecentActivity model = RecentActivity.fromJson(result);
        count = abc.data;

        // recent = model.data ?? [];
        notifyListeners();
        return abc;
      }
    } catch (e) {
      print("Error in fbrcounts: $e");
    }
    return null;
  }



  Future<void> getStatusCount() async {
    try {
      final body = {"p_operation": 1};

      final result = await ApiCalls.post(
          url: Endpoints.statuscounturl,
          body: body
      );

      print("Status Count Response: $result");

      if (result['status'] == "success") {
        final List<dynamic> invoices = result['data'] ?? [];

        final approvedInvoices = invoices
            .where((e) => (e['status'] ?? '').toString().toUpperCase() == 'APPROVED')
            .map((e) => e['invoice_id'])
            .toSet();

        approved = approvedInvoices.length;

        pending = invoices
            .where((e) => (e['status'] ?? '').toString().toUpperCase() == 'PENDING')
            .map((e) => e['invoice_id'])
            .toSet()
            .length;

        created = invoices
            .where((e) => (e['status'] ?? '').toString().toUpperCase() == 'CREATED')
            .map((e) => e['invoice_id'])
            .toSet()
            .length;

        print("Approved: $approved, Pending: $pending, Created: $created");
        notifyListeners();
      }
    } catch (e) {
      print("Error in getStatusCount: $e");
    }
  }
  Future<void> getrecentactivity() async {
    try {
      final body = {"p_operation": 1};

      final result = await ApiCalls.post(
        url: Endpoints.recentactivityurl,
        body: body,
      );

      print("Recent Activity Response: ${result?['data']?.length ?? 0} records");

      if (result != null && result['status'] == 'success') {
        RecentActivity model = RecentActivity.fromJson(result);
        recent = model.data ?? [];
        print("Recent Records Loaded: ${recent.length}");
        calculateDashboardStats();
      }
    } catch (e) {
      print("Error in getrecentactivity: $e");
    }
  }
  Future<void> getrecentactivitywithfilter(String fromdate, String todate) async {
    try {
      final body = {
        "p_operation": 1,
        "p_from_date": fromdate,
        "p_to_date": todate

      };
      print("body to pass for filterecent activity:::: $body ");

      final result = await ApiCalls.post(
        url: Endpoints.recentactivityurl,
        body: body,
      );

      print("Recent Activity Response: ${result?['data']?.length ?? 0} records");
      clearData();
      if (result != null && result['status'] == 'success') {
        RecentActivity model = RecentActivity.fromJson(result);
        recent2 = model.data ?? [];
        print("Recent Records Loaded: ${recent2.length}");
        calculateDashboardStats();
      }
    } catch (e) {
      print("Error in getrecentactivity: $e");
    }
  }
}