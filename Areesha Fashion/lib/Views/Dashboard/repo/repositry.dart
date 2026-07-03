import 'dart:ui';


import 'package:fbrinvoices/Views/Dashboard/Models/status.dart';
import 'package:fbrinvoices/Views/Dashboard/widgets/colorswidget.dart';
import 'package:flutter/material.dart';

import '../Models/MetricModels.dart';
import '../Models/Overveiwmodel.dart';
import '../Models/chartbarmodel.dart';

class DashboardRepository {
  static List<String> filters() => [
    "Today",
    "This Week",
    "This Month",
    "Custom Range",
  ];

  // static List<MetricModel> metrics() => const [
  //   MetricModel(
  //     color1: Color(0xff2563EB),
  //     color2: Color(0xff1D4ED8),
  //     title: 'TOTAL INVOICES',
  //     value: '1,284',
  //     percent: '12.4%',
  //     icon: Icons.description_outlined,
  //   ),
  //   MetricModel(
  //     color1: Color(0xff059669),
  //     color2: Color(0xff047857),
  //     title: 'SALES TAX',
  //     value: 'Rs4.2M',
  //     percent: '8.1%',
  //     icon: Icons.attach_money_rounded,
  //   ),
  //   MetricModel(
  //     color1: DashboardColors.metricPurple1,
  //     color2: DashboardColors.metricPurple2,
  //     title: 'INCOME TAX',
  //     value: 'Rs1.1M',
  //     percent: '6.5%',
  //     icon: Icons.account_balance_wallet_outlined,
  //   ),
  // ];



}