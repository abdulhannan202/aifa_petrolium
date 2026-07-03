import 'package:flutter/material.dart';

import '../Core/Apicalls.dart';
import '../Core/Endpoints.dart';
import '../Views/ReportModel/reportmodel.dart';

class Reportcontroller extends ChangeNotifier {
  bool isLoading = false;

  List<Filters> recent = [];
  List<ReportDatalist> data = [];
  String topBuyer = "-";
  int topBuyerInvoices = 0;

  double totalTaxCollection = 0;

  String topItem = "-";
  int topItemQty = 0;
  void clearData() {
    data.clear();
    notifyListeners();
  }
  void calculateDashboardStats() {
    if (data == null || data!.isEmpty) {
      topBuyer = "-";
      topBuyerInvoices = 0;
      totalTaxCollection = 0;

      notifyListeners();
      return;
    }

    // ==========================
    // TOP BUYER
    // ==========================
    Map<String, int> buyerCount = {};

    // ==========================
    // TOTAL TAX COLLECTION
    // ==========================
    double taxTotal = 0;

    for (var invoice in data!) {
      // Buyer Count
      final customer =
          invoice.customerName?.trim() ?? invoice.customer?.trim() ?? "Unknown";

      buyerCount[customer] = (buyerCount[customer] ?? 0) + 1;

      // Tax Total
      taxTotal +=
          double.tryParse(invoice.salesTax?.toString() ?? "0") ?? 0;
    }

    // Find Top Buyer
    String buyer = "-";
    int maxInvoices = 0;

    buyerCount.forEach((customer, count) {
      if (count > maxInvoices) {
        maxInvoices = count;
        buyer = customer;
      }
    });

    topBuyer = buyer;
    topBuyerInvoices = maxInvoices;

    totalTaxCollection = taxTotal;

    notifyListeners();
  }
  Future<void> fbrcounts(
      String fromdate,
      String todate,
      ) async {
    try {
      isLoading = true;
      notifyListeners();

      final result = await ApiCalls.getdata1(
        url:
        '${Endpoints.reportlov}?status=active&from_date=$fromdate&to_date=$todate',
      );

      if (result != null && result['success'] == true) {
        final abc = ReportfilterData.fromJson(result);

        recent = [];

        if (abc.filters != null) {
          recent.add(abc.filters!);
        }

        print("FILTERS LENGTH = ${recent.length}");
      }
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
  Future<void> RepoInvicesummarylist(String startdate,String enddate) async {

    try {
        final url = "${Endpoints.invoiceUrl}?start_date=$startdate&end_date=$enddate";
      final result = await ApiCalls.simpleget(
        url: url,
      );

      print("RESULT for get app counts  => $result");

      if (result != null && result['success'] == true) {

        ReportfilterData model =
        ReportfilterData.fromJson(result);

        data = model.data!;
        calculateDashboardStats();


        print("Data In List for get app => ${data}");

        notifyListeners();
      }

    } catch (e) {

      print("ERROR => $e");
    }
  }

}