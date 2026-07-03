import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../Models/invoice_trend.dart';

// ============================================================
// Data Models for API Response
// ============================================================

class DashboardResponse {
  final String status;
  final int code;
  final String message;
  final DashboardData data;

  DashboardResponse({
    required this.status,
    required this.code,
    required this.message,
    required this.data,
  });

  factory DashboardResponse.fromJson(Map<String, dynamic> json) {
    return DashboardResponse(
      status: json['status'] ?? '',
      code: json['code'] ?? 0,
      message: json['message'] ?? '',
      data: DashboardData.fromJson(json['data'] ?? {}),
    );
  }
}

class DashboardData {
  final int resStatus;
  final String resMessage;
  final String totalFbrInvoices;
  final String salesTaxCollected;
  final String exclusiveTax;
  final String totalAmount;

  DashboardData({
    required this.resStatus,
    required this.resMessage,
    required this.totalFbrInvoices,
    required this.salesTaxCollected,
    required this.exclusiveTax,
    required this.totalAmount,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      resStatus: json['res_status'] ?? 0,
      resMessage: json['res_message'] ?? '',
      totalFbrInvoices: json['total_fbr_invoices']?.toString() ?? '0',
      salesTaxCollected: json['sales_tax_collected']?.toString() ?? '0',
      exclusiveTax: json['exclusive_tax']?.toString() ?? '0',
      totalAmount: json['total_amount']?.toString() ?? '0',
    );
  }

  bool get hasNoData {
    final total = double.tryParse(totalAmount) ?? 0;
    final invoices = int.tryParse(totalFbrInvoices) ?? 0;
    return total <= 0 && invoices <= 0;
  }
}

class DashboardRequest {
  final int pOperation;
  final String pFromDate;
  final String pToDate;

  DashboardRequest({
    required this.pOperation,
    required this.pFromDate,
    required this.pToDate,
  });

  Map<String, dynamic> toJson() {
    return {
      'p_operation': pOperation,
      'p_from_date': pFromDate,
      'p_to_date': pToDate,
    };
  }
}

// ============================================================
// API Service
// ============================================================

class DashboardApiService {
  static const String baseUrl = 'http://84.16.235.111:2107';
  static const String endpoint = '/api/dashboard-date';

  Future<DashboardResponse> fetchDashboardData({
    required String fromDate,
    required String toDate,
  }) async {
    try {
      final request = DashboardRequest(
        pOperation: 1,
        pFromDate: fromDate,
        pToDate: toDate,
      );

      final response = await http.post(
        Uri.parse('$baseUrl$endpoint'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(request.toJson()),
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> responseData = jsonDecode(response.body);
        return DashboardResponse.fromJson(responseData);
      } else {
        throw Exception('Failed to load data: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}

// ============================================================
// Chart Data Model
// ============================================================

class TrendChartBarData {
  final String label;
  final double value;

  TrendChartBarData({
    required this.label,
    required this.value,
  });
}

// ============================================================
// Provider for Dashboard Data
// ============================================================

class DashboardDataProvider extends ChangeNotifier {
  final DashboardApiService _apiService = DashboardApiService();

  bool _isLoading = false;
  String _errorMessage = '';
  DashboardResponse? _dashboardData;
  String _currentFromDate = '';
  String _currentToDate = '';

  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  DashboardResponse? get dashboardData => _dashboardData;

  List<TrendChartBarData> getTrendBars(DateTime fromDate, DateTime toDate) {
    if (_dashboardData == null) return [];

    final totalAmount = double.tryParse(_dashboardData!.data.totalAmount) ?? 0;

    if (totalAmount <= 0) return [];

    final days = toDate.difference(fromDate).inDays + 1;
    if (days <= 0) return [];

    final List<TrendChartBarData> bars = [];

    for (int i = 0; i < days && i < 14; i++) {
      final currentDate = fromDate.add(Duration(days: i));
      final position = i / (days - 1);
      final weight = 4 * position * (1 - position);
      final value = totalAmount * (0.4 + weight * 0.6) / days;

      bars.add(TrendChartBarData(
        label: DateFormat('dd/MM').format(currentDate),
        value: value,
      ));
    }

    return bars;
  }

  bool get hasNoData {
    if (_dashboardData == null) return true;
    return _dashboardData!.data.hasNoData;
  }

  Future<void> fetchData({required String fromDate, required String toDate}) async {
    _isLoading = true;
    _errorMessage = '';
    _currentFromDate = fromDate;
    _currentToDate = toDate;
    notifyListeners();

    try {
      final data = await _apiService.fetchDashboardData(
        fromDate: fromDate,
        toDate: toDate,
      );
      _dashboardData = data;
      _errorMessage = '';
    } catch (e) {
      _errorMessage = e.toString();
      _dashboardData = null;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}

// ============================================================
// Main Invoice Trend Card Widget - OPTIMIZED (Reduced left space)
// ============================================================

class InvoiceTrendCard extends StatefulWidget {
  final String selectedFilter;
  final List<Invoice> invoices;

  const InvoiceTrendCard({
    super.key,
    required this.selectedFilter,
    required this.invoices,
  });

  @override
  State<InvoiceTrendCard> createState() => _InvoiceTrendCardState();
}

class _InvoiceTrendCardState extends State<InvoiceTrendCard> {
  Map<String, String> _parseFilterDates() {
    final filter = widget.selectedFilter;
    final datePattern = RegExp(r'(\d{4}-\d{2}-\d{2})');
    final matches = datePattern.allMatches(filter).toList();
    if (matches.length >= 2) {
      return {
        'fromDate': matches[0].group(0)!,
        'toDate': matches[1].group(0)!,
      };
    }
    final toDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final fromDate = DateFormat('yyyy-MM-dd').format(DateTime.now().subtract(const Duration(days: 7)));
    return {'fromDate': fromDate, 'toDate': toDate};
  }

  String _formatYAxis(double value) {
    if (value >= 1000000) {
      return "${(value / 1000000).toStringAsFixed(1)}M";
    }
    if (value >= 1000) {
      return "${(value / 1000).toStringAsFixed(0)}K";
    }
    return value.toStringAsFixed(0);
  }

  String _formatCompact(double value) {
    if (value >= 1000000) return '${(value / 1000000).toStringAsFixed(1)}M';
    if (value >= 1000) return '${(value / 1000).toStringAsFixed(0)}K';
    return value.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    final invoices = widget.invoices;

    final totalInvoices = invoices.length;

    final totalAmount = invoices.fold<double>(
      0.0,
          (sum, item) => sum + item.totalAmount,
    );

    // Group invoices by date
    final Map<DateTime, double> groupedByDate = {};
    for (final invoice in invoices) {
      final date = DateTime(invoice.invoiceDate.year, invoice.invoiceDate.month, invoice.invoiceDate.day);
      groupedByDate[date] = (groupedByDate[date] ?? 0) + invoice.totalAmount;
    }

    // Sort dates and create bar data
    final sortedDates = groupedByDate.keys.toList()..sort();
    final bars = sortedDates.map((date) {
      return TrendChartBarData(
        label: DateFormat('dd/MM/yyyy').format(date),
        value: groupedByDate[date] ?? 0,
      );
    }).toList();

    // Empty state
    if (invoices.isEmpty || bars.isEmpty) {
      return _buildEmptyState();
    }

    // Calculate max value for scaling
    final maxValue = bars.map((e) => e.value).reduce((a, b) => a > b ? a : b).clamp(1.0, double.infinity);

    // Y-axis labels
    final yLabels = [
      0.0,
      maxValue / 4,
      maxValue / 2,
      maxValue * 0.75,
      maxValue,
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Invoice Trend",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Invoice Amount Overview",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Chart Area - OPTIMIZED with reduced left spacing
          _buildChartArea(bars, maxValue, yLabels),

          const SizedBox(height: 20),
          const Divider(),
          const SizedBox(height: 12),

          // Footer Stats
          //_buildFooterStats(totalInvoices, totalAmount),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Invoice Trend",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Invoice Amount Overview",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 60),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Color(0xffFEF3C7),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.inbox_outlined,
                    size: 32,
                    color: Color(0xffD97706),
                  ),
                ),
                const SizedBox(height: 12),
                const Text(
                  "No Record Found",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xff78350F),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'No invoices found for selected date range',
                  style: TextStyle(
                    fontSize: 11,
                    color: Colors.grey.shade500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildChartArea(List<TrendChartBarData> bars, double maxValue, List<double> yLabels) {
    return SizedBox(
      height: 220,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Y Axis Labels - Width reduced from 50 to 45
          SizedBox(
            width: 45,
            height: 180,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: yLabels.reversed.map((value) {
                return Text(
                  _formatYAxis(value),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                );
              }).toList(),
            ),
          ),

          // Spacing between Y-axis and bars - Reduced from 8 to 4
          const SizedBox(width: 4),

          // Bars Container with Horizontal Scroll - Now starts immediately
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start, // Align to start
                children: bars.asMap().entries.map((entry) {
                  final bar = entry.value;
                  final barHeight = (bar.value / maxValue) * 150;
                  return Padding(
                    // Reduced horizontal padding from 6 to 3
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: SizedBox(
                      width: 50,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          // Value on top of bar
                          if (bar.value > 0)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                _formatCompact(bar.value),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff4F46E5),
                                ),
                              ),
                            ),
                          // Bar
                          Container(
                            height: barHeight.clamp(2.0, 150.0),
                            width: 36,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Color(0xff3B5BDB),
                                  Color(0xff7C3AED),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Date Label
                          SizedBox(
                            width: 50,
                            child: Text(
                              bar.label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 8,
                                fontWeight: FontWeight.w900,
                                color: Color(0xff8A94A6),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterStats(int totalInvoices, double totalAmount) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$totalInvoices Invoices",
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
        Text(
          "Rs ${totalAmount.toStringAsFixed(2)}",
          style: const TextStyle(
            color: Color(0xff10B981),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}

// ============================================================
// Alternative: API-Based Invoice Trend Card (Also Optimized)
// ============================================================

class ApiInvoiceTrendCard extends StatelessWidget {
  final String selectedFilter;

  const ApiInvoiceTrendCard({
    super.key,
    required this.selectedFilter,
  });

  Map<String, String> _parseFilterDates() {
    final filter = selectedFilter;
    final datePattern = RegExp(r'(\d{4}-\d{2}-\d{2})');
    final matches = datePattern.allMatches(filter).toList();
    if (matches.length >= 2) {
      return {
        'fromDate': matches[0].group(0)!,
        'toDate': matches[1].group(0)!,
      };
    }
    final toDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final fromDate = DateFormat('yyyy-MM-dd').format(DateTime.now().subtract(const Duration(days: 7)));
    return {'fromDate': fromDate, 'toDate': toDate};
  }

  String _formatYAxis(double value) {
    if (value >= 1000000) {
      return "${(value / 1000000).toStringAsFixed(1)}M";
    }
    if (value >= 1000) {
      return "${(value / 1000).toStringAsFixed(0)}K";
    }
    return value.toStringAsFixed(0);
  }

  String _formatCompact(double value) {
    if (value >= 1000000) return '${(value / 1000000).toStringAsFixed(1)}M';
    if (value >= 1000) return '${(value / 1000).toStringAsFixed(0)}K';
    return value.toStringAsFixed(0);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardDataProvider>(context);
    final dates = _parseFilterDates();

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Invoice Trend",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "Invoice Amount Overview",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 25),

          // Chart Content based on state
          _buildChartContent(provider, dates),

          // const SizedBox(height: 20),
          // const Divider(),
          // const SizedBox(height: 12),
          //
          // // Footer Stats
          // _buildFooterStats(provider),
        ],
      ),
    );
  }

  Widget _buildChartContent(DashboardDataProvider provider, Map<String, String> dates) {
    // Loading state
    if (provider.isLoading) {
      return const SizedBox(
        height: 200,
        child: Center(
          child: CircularProgressIndicator(color: Color(0xff4F46E5)),
        ),
      );
    }

    // Error state
    if (provider.errorMessage.isNotEmpty) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.error_outline, color: Colors.red.shade400, size: 40),
              const SizedBox(height: 8),
              Text(
                'Failed to load data',
                style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
              ),
              const SizedBox(height: 4),
              Text(
                provider.errorMessage,
                style: TextStyle(color: Colors.grey.shade500, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      );
    }

    // No Data state
    if (provider.dashboardData == null || provider.hasNoData) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xffFEF3C7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.inbox_outlined,
                  size: 32,
                  color: Color(0xffD97706),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'No Record Found',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff78350F),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'No invoices found for selected date range',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final fromDate = DateTime.parse(dates['fromDate']!);
    final toDate = DateTime.parse(dates['toDate']!);
    final bars = provider.getTrendBars(fromDate, toDate);

    if (bars.isEmpty) {
      return SizedBox(
        height: 200,
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: const BoxDecoration(
                  color: Color(0xffFEF3C7),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.bar_chart,
                  size: 32,
                  color: Color(0xffD97706),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'No Record Found',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xff78350F),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'No data available for selected range',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final maxValue = bars.map((e) => e.value).reduce((a, b) => a > b ? a : b).clamp(1.0, double.infinity);
    final yLabels = [
      0.0,
      maxValue / 4,
      maxValue / 2,
      maxValue * 0.75,
      maxValue,
    ];

    return SizedBox(
      height: 220,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Y Axis Labels - Width reduced from 50 to 45
          SizedBox(
            width: 45,
            height: 180,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: yLabels.reversed.map((value) {
                return Text(
                  _formatYAxis(value),
                  style: const TextStyle(
                    fontSize: 11,
                    color: Colors.grey,
                  ),
                );
              }).toList(),
            ),
          ),

          // Spacing between Y-axis and bars - Reduced from 8 to 4
          const SizedBox(width: 4),

          // Bars
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.start, // Align to start
                children: bars.map((bar) {
                  final barHeight = (bar.value / maxValue) * 150;
                  return Padding(
                    // Reduced horizontal padding from 6 to 3
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: SizedBox(
                      width: 50,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          if (bar.value > 0)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Text(
                                _formatCompact(bar.value),
                                style: const TextStyle(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xff4F46E5),
                                ),
                              ),
                            ),
                          Container(
                            height: barHeight.clamp(2.0, 150.0),
                            width: 36,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                begin: Alignment.bottomCenter,
                                end: Alignment.topCenter,
                                colors: [
                                  Color(0xff3B5BDB),
                                  Color(0xff7C3AED),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                          const SizedBox(height: 8),
                          SizedBox(
                            width: 50,
                            child: Text(
                              bar.label,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                color: Color(0xff8A94A6),
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterStats(DashboardDataProvider provider) {
    if (provider.dashboardData == null || provider.hasNoData) {
      return const Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("0 Invoices", style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
          Text("Rs 0.00", style: TextStyle(color: Color(0xff10B981), fontWeight: FontWeight.bold, fontSize: 14)),
        ],
      );
    }

    final data = provider.dashboardData!.data;
    final totalAmount = double.tryParse(data.totalAmount) ?? 0;
    final fbrInvoices = int.tryParse(data.totalFbrInvoices) ?? 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "$fbrInvoices Invoices",
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
        ),
        Text(
          "Rs ${totalAmount.toStringAsFixed(2)}",
          style: const TextStyle(
            color: Color(0xff10B981),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}