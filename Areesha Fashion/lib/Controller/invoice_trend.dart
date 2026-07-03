import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

import '../Views/Dashboard/Models/invoice_trend.dart';

class InvoiceRepository {
  static const String baseUrl =
      "http://84.16.235.111:2111/api/invoices";

  Future<List<Invoice>> fetchInvoices({
    required String startDate,
    required String endDate,
  }) async {
    final body = {
      "p_operation": 1,
      "p_from_date": startDate,
      "p_to_date": endDate,
    };

    print("URL => $baseUrl");
    print("Request Body => $body");

    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode(body),
    );

    print("Status Code => ${response.statusCode}");
    print("Response => ${response.body}");

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return (data['data'] as List)
          .map((e) => Invoice.fromJson(e))
          .toList();
    }

    throw Exception(
      "Failed to load invoices: ${response.statusCode}",
    );
  }
}

class InvoiceProvider extends ChangeNotifier {
  final InvoiceRepository repo = InvoiceRepository();

  List<Invoice> invoices = [];
  bool isLoading = false;

  Future<void> loadInvoices({
    required String startDate,
    required String endDate,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      invoices = await repo.fetchInvoices(
        startDate: startDate,
        endDate: endDate,
      );
    } catch (e) {
      print("Invoice Error => $e");
      invoices = [];
    }

    isLoading = false;
    notifyListeners();
  }
}