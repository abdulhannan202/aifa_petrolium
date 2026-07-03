import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../Controller/reportcontroller.dart';
import '../Controller/invoice_trend.dart';
import 'Dashboard/Models/helperclass.dart';
import 'Dashboard/repo/fbrcountrepo.dart';
import 'Dashboard/widgets/CUSTOMIZEDROPBOX.dart';
import 'Dashboard/widgets/FilterRow.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String formatDate(DateTime d) {
    return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final fbrRepo = context.read<Fbrcountrepo>();
      final now = DateTime.now();

      final startDate = DateTime(now.year, now.month, 1);
      final endDate = DateTime(now.year, now.month + 1, 0);
      await fbrRepo.fbrcounts(startDate.toString(), endDate.toString());
    });
  }

  String selectedFilter = "7D";
  bool _loaded = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (!_loaded) {
      _loaded = true;
      _loadData();
    }
  }

  Future<void> _loadData() async {
    final now = DateTime.now();

    await context.read<Fbrcountrepo>().fbrcounts(
      DateFormat('yyyy-MM-dd').format(
        DateTime(now.year, now.month, 1),
      ),
      DateFormat('yyyy-MM-dd').format(
        DateTime(now.year, now.month + 1, 0),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<Fbrcountrepo>(context);
    final data = provider.count;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: Colors.white,
        title: const Text(
          'Reports',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
            color: Color(0xFF1E293B),
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.grey.shade100,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 16,
              crossAxisSpacing: 16,
              childAspectRatio: 1.4,
              children: [
                _StatCard(
                  label: 'THIS MONTH',
                  value: "Rs ${data?.totalAmount ?? 0}",
                  change: '',
                  icon: Icons.trending_up_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF818CF8)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                _StatCard(
                  label: 'INVOICES',
                  value: "${data?.totalFbrInvoices ?? 0}",
                  change: '',
                  icon: Icons.receipt_long_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF10B981), Color(0xFF34D399)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                _StatCard(
                  label: 'TAX COLLECTED',
                  value: "Rs ${data?.salesTaxCollected ?? 0}",
                  change: '',
                  icon: Icons.account_balance_wallet_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFFF59E0B), Color(0xFFFBBF24)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                _StatCard(
                  label: 'EXCLUSIVE TAX',
                  value: "Rs ${data?.exclusiveTax ?? 0}",
                  change: '',
                  icon: Icons.verified_rounded,
                  gradient: const LinearGradient(
                    colors: [Color(0xFF8B5CF6), Color(0xFFA78BFA)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Invoice Reports Section
            _SectionHeader(
              title: 'Invoice Reports',
              icon: Icons.receipt_outlined,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ReportCard(
                    onTap: () async {
                      Provider.of<Fbrcountrepo>(context, listen: false)
                          .clearData();
                      await showDialog<Map<String, DateTime>>(
                        context: context,
                        builder: (context) => CustomDateRangeDialog(
                          reporttype: 'Invoice Summary',
                        ),
                      );
                    },
                    icon: Icons.calendar_month_rounded,
                    iconColor: const Color(0xFF4F46E5),
                    iconBg: const Color(0xFFEEF2FF),
                    title: 'Invoice Summary',
                    subtitle: 'Updated hourly',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ReportCard(
                    onTap: () async {
                      Provider.of<Fbrcountrepo>(context, listen: false)
                          .clearData();
                      await showDialog<Map<String, DateTime>>(
                        context: context,
                        builder: (context) => CustomDateRangeDialog(
                          reporttype: 'Invoice Trends',
                        ),
                      );
                    },
                    icon: Icons.show_chart_rounded,
                    iconColor: const Color(0xFF10B981),
                    iconBg: const Color(0xFFECFDF5),
                    title: 'Invoice Trends',
                    subtitle: '12-month view',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Tax Reports Section
            _SectionHeader(
              title: 'Tax Reports',
              icon: Icons.request_quote_outlined,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ReportCard(
                    onTap: () async {
                      Provider.of<Fbrcountrepo>(context, listen: false)
                          .clearData();
                      await showDialog<Map<String, DateTime>>(
                        context: context,
                        builder: (context) => CustomDateRangeDialog(
                          reporttype: 'Tax Collection',
                        ),
                      );
                    },
                    icon: Icons.attach_money_rounded,
                    iconColor: const Color(0xFF4F46E5),
                    iconBg: const Color(0xFFEEF2FF),
                    title: 'Tax Collection',
                    subtitle: 'Live data',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ReportCard(
                    onTap: () async {
                      Provider.of<Fbrcountrepo>(context, listen: false)
                          .clearData();
                      await showDialog<Map<String, DateTime>>(
                        context: context,
                        builder: (context) => CustomDateRangeDialog(
                          reporttype: 'Tax Trends',
                        ),
                      );
                    },
                    icon: Icons.bar_chart_rounded,
                    iconColor: const Color(0xFF4F46E5),
                    iconBg: const Color(0xFFEEF2FF),
                    title: 'Tax Trends',
                    subtitle: 'Monthly view',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 32),

            // Buyer & Item Reports Section
            _SectionHeader(
              title: 'Buyer & Item Reports',
              icon: Icons.analytics_outlined,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: _ReportCard(
                    onTap: () async {
                      Provider.of<Fbrcountrepo>(context, listen: false)
                          .clearData();
                      await showDialog<Map<String, DateTime>>(
                        context: context,
                        builder: (context) => CustomDateRangeDialog(
                          reporttype: 'Top Buyers',
                        ),
                      );
                    },
                    icon: Icons.people_alt_rounded,
                    iconColor: const Color(0xFF7C3AED),
                    iconBg: const Color(0xFFF5F3FF),
                    title: 'Top Buyers',
                    subtitle: 'By revenue',
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: _ReportCard(
                    onTap: () async {
                      Provider.of<Fbrcountrepo>(context, listen: false)
                          .clearData();
                      await showDialog<Map<String, DateTime>>(
                        context: context,
                        builder: (context) => CustomDateRangeDialog(
                          reporttype: 'Top Items',
                        ),
                      );
                    },
                    icon: Icons.shopping_bag_rounded,
                    iconColor: const Color(0xFF10B981),
                    iconBg: const Color(0xFFECFDF5),
                    title: 'Top Items',
                    subtitle: 'Best sellers',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}

// ================= STAT CARD =================
class _StatCard extends StatelessWidget {
  final String label;
  final String value;
  final String change;
  final IconData icon;
  final Gradient gradient;

  const _StatCard({
    required this.label,
    required this.value,
    required this.change,
    required this.icon,
    required this.gradient,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: gradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          const Spacer(),
          Text(
            label,
            style: TextStyle(
              color: Colors.white.withOpacity(0.9),
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
            overflow: TextOverflow.ellipsis,
          ),
          if (change.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              change,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// ================= SECTION HEADER =================
class _SectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const _SectionHeader({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFF4F46E5).withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, size: 20, color: const Color(0xFF4F46E5)),
        ),
        const SizedBox(width: 12),
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: Color(0xFF1E293B),
          ),
        ),
      ],
    );
  }
}

// ================= REPORT CARD =================
class _ReportCard extends StatelessWidget {
  final VoidCallback onTap;
  final IconData icon;
  final Color iconColor;
  final Color iconBg;
  final String title;
  final String subtitle;

  const _ReportCard({
    required this.onTap,
    required this.icon,
    required this.iconColor,
    required this.iconBg,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 2),
            ),
          ],
          border: Border.all(
            color: Colors.grey.shade100,
            width: 1,
          ),
        ),
        child: Row(
          children: [

            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: iconBg,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(icon, color: iconColor, size: 22),
                  ),
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 16,
              color: Colors.grey.shade400,
            ),
          ],
        ),
      ),
    );
  }
}