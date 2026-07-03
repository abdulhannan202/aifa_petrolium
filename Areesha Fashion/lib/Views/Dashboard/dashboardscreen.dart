import 'package:fbrinvoices/Views/Dashboard/Models/Dashboardkeycount.dart';
import 'package:fbrinvoices/Views/Dashboard/repo/fbrcountrepo.dart';
import 'package:fbrinvoices/Views/Dashboard/repo/repositry.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/FilterRow.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/TopBar.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/colorswidget.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/daterangefilterforrecentactivity.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/metricscard.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/overveiw.dart';

import 'package:fbrinvoices/Views/Dashboard/widgets/suctioncard.dart';
import 'package:fbrinvoices/Views/Notification/Controller/notificationrepo.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/recentactivity.dart' show DashboardPreview;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../Controller/invoice_trend.dart';
import '../../Controller/loginrepo.dart';
import '../../Core/Prefrences.dart';
import 'Models/MetricModels.dart';
import 'Models/Overveiwmodel.dart';
import 'Models/helperclass.dart';
import 'Models/invoice_trend.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _navIndex = 0;
  InvoiceData? data;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // context.read<Notificationrepo>().notificationscounts(91, 34);
      // context.read<Fbrcountrepo>().getInvoiceSummary();

      final fbrRepo = context.read<Fbrcountrepo>();

      final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

      await fbrRepo.fbrcounts(today, today);

      // Invoice API Call
      await context.read<InvoiceProvider>().loadInvoices(
        startDate: today,
        endDate: today,
      );

      fbrRepo.getStatusCount();
    });
  }
  Future<void> _refreshData() async {
    final fbrRepo = context.read<Fbrcountrepo>();

    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());

    await context.read<Notificationrepo>().notificationscounts(91, 34);

    await fbrRepo.fbrcounts(today, today);

    await context.read<InvoiceProvider>().loadInvoices(
      startDate: today,
      endDate: today,
    );

    await fbrRepo.getStatusCount();

    await fbrRepo.getrecentactivitywithfilter(
      today,
      today,
    );
  }
  String selectedFilter1 = "current";
  String selectedFilter = "7D";
  Map<String, String> currentDateRange = {};

  String formatNumber(dynamic value) {
    final number = num.tryParse(value.toString()) ?? 0;
    return NumberFormat('#,##0').format(number);
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Fbrcountrepo>(context);
    final provider1 = Provider.of<Fbrcountrepo>(context);

    final List<MetricModel> metrics = [
      MetricModel(
        title: "TOTAL INVOICE",
        value: formatNumber(
          provider.count?.totalFbrInvoices ?? 0,
        ),
        percent: "", // Removed percent
        icon: Icons.receipt_long,
        color1: const Color(0xff2563EB),
        color2: const Color(0xff1D4ED8),
      ),
      MetricModel(
        title: "SALES TAX",
        value: formatNumber(
          provider.count?.salesTaxCollected ?? 0,
        ),
        percent: "", // Removed percent
        icon: Icons.bar_chart,
        color1: const Color(0xff059669),
        color2: const Color(0xff047857),
      ),
      MetricModel(
        title: "EXCLUSIVE TAX",
        value: formatNumber(
          provider.count?.exclusiveTax ?? 0,
        ),
        percent: "", // Removed percent
        icon: Icons.account_balance_wallet,
        color1: DashboardColors.metricPurple1,
        color2: DashboardColors.metricPurple2,
      ),
      MetricModel(
        title: "TOTAL AMOUNT",
        value: formatNumber(
          provider.count?.totalAmount ?? 0,
        ),
        percent: "", // Removed percent
        icon: Icons.account_balance_wallet,
        color1: DashboardColors.metricYellow1,
        color2: DashboardColors.metricYellow2,
      ),
    ];

    final List<OverviewModel> overview = [
      OverviewModel(
        bgColor: DashboardColors.greenBg,
        iconBg: DashboardColors.greenIconBg,
        iconColor: DashboardColors.green,
        number: provider1.approved.toString() ?? "0",
        title: 'APPROVED',
        icon: Icons.check_circle_rounded,
      ),
      OverviewModel(
        bgColor: DashboardColors.blueBg,
        iconBg: DashboardColors.blueIconBg,
        iconColor: DashboardColors.blue,
        number: provider1.created.toString() ?? "0",
        title: 'CREATED',
        icon: Icons.add_circle_outline_rounded,
      ),
      OverviewModel(
        bgColor: DashboardColors.pendingBg,
        iconBg: DashboardColors.pendingIconBg,
        iconColor: DashboardColors.pending,
        number: provider1.pending.toString() ?? "0",
        title: 'PENDING',
        icon: Icons.schedule_rounded,
      ),
    ];

    return Scaffold(
      backgroundColor: DashboardColors.bg,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: RefreshIndicator(
            onRefresh: _refreshData,
            child: Column(
              children: [
                const SizedBox(height: 5),
                Consumer<Notificationrepo>(
                  builder: (context, stf, child) {
                    return TopBar(
                      badgescount: stf.unreadNotification,
                    );
                  },
                ),
                const SizedBox(height: 24),
                FilterRow(
                  onChanged: (index, value) {
                    final range = DateFilterHelper.getRange(value);
                    setState(() {
                      selectedFilter = value;
                      currentDateRange = range;
                    });
                    context.read<Fbrcountrepo>().fbrcounts(
                      range["from"]!,
                      range["to"]!,
                    );
                    context
                        .read<InvoiceProvider>()
                        .loadInvoices(
                      startDate: range["from"].toString(),
                      endDate: range["to"].toString(),
                    );
                    context.read<Fbrcountrepo>().getrecentactivitywithfilter(
                      range["from"]!,
                      range["to"]!,
                    );
                  },
                ),
                const SizedBox(height: 5),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SectionHeader(
                          title: 'Key Metrics',
                          actionText: 'View All',
                        ),
                        const SizedBox(height: 6),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: List.generate(
                              metrics.length,
                                  (i) => Padding(
                                padding: const EdgeInsets.only(right: 4),
                                child: SizedBox(
                                  width: 120, // Reduced width
                                  height: 100, // Reduced height
                                  child: MetricCard(
                                    data: metrics[i],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        const SectionHeader(
                          title: 'All Invoices FBR Overview',
                          actionText: '',
                        ),
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            for (int i = 0; i < overview.length; i++) ...[
                              Expanded(
                                child: OverviewCard(
                                  data: overview[i],
                                ),
                              ),
                              if (i < overview.length - 1)
                                const SizedBox(width: 12),
                            ],
                          ],
                        ),
                        const SizedBox(height: 12),
                        Consumer2<Fbrcountrepo, InvoiceProvider>(
                            builder: (context, fbr, invoiceProvider, child) {
                              final range = currentDateRange.isEmpty
                                  ? DateFilterHelper.getRange(selectedFilter)
                                  : currentDateRange;
                              final filteredRecentData = DateRangeFilter.filterRecentDataByDateRange(
                                fbr.recent2,
                                range["from"]!,
                                range["to"]!,
                              );

                              print('=== FILTER DEBUG ===');
                              print('Date Range: ${range["from"]} to ${range["to"]}');
                              print('Total Invoices: ${invoiceProvider.invoices.length}');
                              print('Total Recent: ${fbr.recent2.length}');
                              print('Filtered Recent: ${filteredRecentData.length}');
                              print('===================');
                              for (final item in filteredRecentData) {
                                print(
                                  'InvoiceId=${item.invoiceId}, '
                                      'InvoiceNo=${item.invoiceNo}, '
                                      'Status=${item.status}, '
                                      'Date=${item.createdDate}',
                                );
                              }
                              final uniqueInvoices = filteredRecentData
                                  .map((e) => e.invoiceId)
                                  .toSet();

                              print('Filtered Count: ${filteredRecentData.length}');
                              print('Unique Count: ${uniqueInvoices.length}');
                              return DashboardPreview(
                                recentlist: filteredRecentData,
                                selectedFilter: selectedFilter,
                                invoices: invoiceProvider.invoices,
                              );
                            }
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}