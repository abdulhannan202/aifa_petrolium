import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../Constraints/Constfonts.dart';
import 'Notification/Controller/notificationrepo.dart';
import 'Notification/Models/Notificationcount.dart';

// ─── COLORS ──────────────────────────────────────────────────────────────────

class NotificationColors {
  static const Color background = Color(0xFFF5F7FA);
  static const Color cardBackground = Colors.white;
  static const Color primaryBlue = Color(0xFF1565C0);
  static const Color labelGrey = Color(0xFF9E9E9E);
  static const Color sectionHeader = Color(0xFF9E9E9E);
  static const Color textDark = Color(0xFF1A1A2E);
  static const Color textMedium = Color(0xFF555555);
  static const Color newBadgeBg = Color(0xFFE3F0FF);
  static const Color newBadgeText = Color(0xFF1565C0);
  static const Color divider = Color(0xFFEEEEEE);
  static const Color unreadBg = Color(0xFFBFDFFF);
}

// ─── MODELS ──────────────────────────────────────────────────────────────────

class InvoiceNotification {
  final String title;
  final String message;
  final String timeLabel;
  final bool isRead;
  final int? invoiceId;
  final int id;

  const InvoiceNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.isRead,
    this.invoiceId,
  });
}

// ─── WIDGETS ─────────────────────────────────────────────────────────────────

class NewBadge extends StatelessWidget {
  final int count;
  const NewBadge({super.key, required this.count});

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: NotificationColors.newBadgeBg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        '$count New',
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: NotificationColors.newBadgeText,
        ),
      ),
    );
  }
}

class SectionHeader extends StatelessWidget {
  final String title;
  const SectionHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10, top: 12),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: NotificationColors.sectionHeader,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final InvoiceNotification notification;
  const NotificationCard({super.key, required this.notification});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: notification.isRead
            ? NotificationColors.cardBackground
            : NotificationColors.unreadBg,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Unread indicator dot
          if (!notification.isRead)
            Container(
              margin: const EdgeInsets.only(top: 4, right: 12),
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: NotificationColors.primaryBlue,
                shape: BoxShape.circle,
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        notification.title,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: notification.isRead
                              ? FontWeight.w600
                              : FontWeight.w700,
                          color: NotificationColors.textDark,
                        ),
                      ),
                    ),
                    Text(
                      notification.timeLabel,
                      style: const TextStyle(
                        fontSize: 11,
                        color: NotificationColors.labelGrey,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  notification.message,
                  style: const TextStyle(
                    fontSize: 13,
                    color: NotificationColors.textMedium,
                    height: 1.4,
                  ),
                ),
                // if (notification.invoiceId != null) ...[
                //   const SizedBox(height: 8),
                //   Container(
                //     padding: const EdgeInsets.symmetric(
                //       horizontal: 12,
                //       vertical: 4,
                //     ),
                //     decoration: BoxDecoration(
                //       color: NotificationColors.primaryBlue.withOpacity(0.1),
                //       borderRadius: BorderRadius.circular(6),
                //     ),
                //     child: Text(
                //       'Invoice #${notification.invoiceId}',
                //       style: const TextStyle(
                //         fontSize: 12,
                //         fontWeight: FontWeight.w600,
                //         color: NotificationColors.primaryBlue,
                //       ),
                //     ),
                //   ),
                // ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── MAIN SCREEN ─────────────────────────────────────────────────────────────

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<Notifications> notifications = [];
  bool isLoading = false;
  bool hasMore = true;
  int currentPage = 1;
  final int limit = 10;

  // ── Date grouping ────────────────────────────────────────────────────────
  String _sectionLabel(String? createdAt) {
    if (createdAt == null || createdAt.isEmpty) return 'OLDER';
    final dt = DateTime.tryParse(createdAt);
    if (dt == null) return 'OLDER';
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final date = DateTime(dt.year, dt.month, dt.day);
    final diff = today.difference(date).inDays;
    if (diff == 0) return 'TODAY';
    if (diff == 1) return 'YESTERDAY';
    return 'OLDER';
  }

  String _formatTimeLabel(String? createdAt) {
    if (createdAt == null || createdAt.isEmpty) return '';
    try {
      final dt = DateTime.parse(createdAt);
      final hour = dt.hour;
      final minute = dt.minute;
      final amPm = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      return '$displayHour:${minute.toString().padLeft(2, '0')} $amPm';
    } catch (_) {
      return createdAt;
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final repo = Notificationrepo();
      await repo.notificationscounts(91, 34);
    });
    fetchNotifications();
  }

  Future<void> fetchNotifications() async {
    setState(() => isLoading = true);
    try {
      final repo = Notificationrepo();
      final result = await repo.notificationlist();

      if (result != null && result.notifications != null) {
        setState(() {
          notifications = List.from(result.notifications!);
          hasMore = result.notifications!.length == limit;
        });
      } else {
        setState(() => notifications = []);
      }
    } catch (e) {
      setState(() => notifications = []);
    } finally {
      setState(() => isLoading = false);
    }
  }

  Future<void> nextPage() async {
    setState(() => currentPage++);
    await fetchNotifications();
  }

  Future<void> previousPage() async {
    if (currentPage == 1) return;
    setState(() => currentPage--);
    await fetchNotifications();
  }

  InvoiceNotification _map(Notifications item) {
    return InvoiceNotification(
      id: item.id ?? 0,
      title: item.title ?? 'Notification',
      message: item.message ?? '',
      timeLabel: _formatTimeLabel(item.createdAt),
      isRead: item.isRead ?? false,
      invoiceId: item.invoiceId,
    );
  }

  List<Widget> _buildGroupedList() {
    const order = ['TODAY', 'YESTERDAY', 'OLDER'];
    final Map<String, List<Notifications>> grouped = {};

    for (final item in notifications) {
      final label = _sectionLabel(item.createdAt);
      grouped.putIfAbsent(label, () => []).add(item);
    }

    final List<Widget> widgets = [];
    for (final section in order) {
      if (grouped.containsKey(section) && grouped[section]!.isNotEmpty) {
        widgets.add(SectionHeader(title: section));
        for (final item in grouped[section]!) {
          widgets.add(NotificationCard(notification: _map(item)));
        }
        widgets.add(const SizedBox(height: 4));
      }
    }
    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final listWidgets = _buildGroupedList();

    return Scaffold(
      backgroundColor: NotificationColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header ────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Stay Updated',
                        style: TextStyle(
                          fontFamily: ConstFonts.textfont,
                          fontSize: 12,
                          color: NotificationColors.labelGrey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Notifications',
                        style: TextStyle(
                          fontFamily: ConstFonts.headingfont,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: NotificationColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  Consumer<Notificationrepo>(
                    builder: (context, stf, child) {
                      return NewBadge(count: stf.unreadNotification);
                    },
                  ),
                ],
              ),
            ),

            // ── List ──────────────────────────────────────────────
            Expanded(
              child: isLoading
                  ? const Center(
                child: CircularProgressIndicator(
                  color: NotificationColors.primaryBlue,
                ),
              )
                  : notifications.isEmpty
                  ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.notifications_off_outlined,
                      size: 64,
                      color: NotificationColors.labelGrey,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'No Notifications',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: NotificationColors.textDark,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "You're all caught up!",
                      style: TextStyle(
                        fontSize: 14,
                        color: NotificationColors.labelGrey,
                      ),
                    ),
                  ],
                ),
              )
                  : ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                itemCount: listWidgets.length,
                itemBuilder: (_, i) => listWidgets[i],
              ),
            ),

            // ── Pagination ────────────────────────────────────────
            // if (notifications.isNotEmpty)
            //   Padding(
            //     padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
            //     child: Row(
            //       children: [
            //         Expanded(
            //           child: OutlinedButton(
            //             style: OutlinedButton.styleFrom(
            //               side: const BorderSide(
            //                 color: NotificationColors.primaryBlue,
            //               ),
            //               shape: RoundedRectangleBorder(
            //                 borderRadius: BorderRadius.circular(12),
            //               ),
            //               padding: const EdgeInsets.symmetric(vertical: 14),
            //             ),
            //             onPressed: currentPage == 1 ? null : previousPage,
            //             child: const Text(
            //               'Previous',
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //                 color: NotificationColors.primaryBlue,
            //               ),
            //             ),
            //           ),
            //         ),
            //         const SizedBox(width: 10),
            //         Container(
            //           padding: const EdgeInsets.symmetric(
            //             horizontal: 16,
            //             vertical: 14,
            //           ),
            //           decoration: BoxDecoration(
            //             color: NotificationColors.primaryBlue,
            //             borderRadius: BorderRadius.circular(12),
            //           ),
            //           child: Text(
            //             '$currentPage',
            //             style: const TextStyle(
            //               fontSize: 14,
            //               fontWeight: FontWeight.w700,
            //               color: Colors.white,
            //             ),
            //           ),
            //         ),
            //         const SizedBox(width: 10),
            //         Expanded(
            //           child: OutlinedButton(
            //             style: OutlinedButton.styleFrom(
            //               side: BorderSide(
            //                 color: hasMore
            //                     ? NotificationColors.primaryBlue
            //                     : Colors.grey.shade300,
            //               ),
            //               shape: RoundedRectangleBorder(
            //                 borderRadius: BorderRadius.circular(12),
            //               ),
            //               padding: const EdgeInsets.symmetric(vertical: 14),
            //             ),
            //             onPressed: hasMore ? nextPage : null,
            //             child: Text(
            //               'Next',
            //               style: TextStyle(
            //                 fontSize: 14,
            //                 fontWeight: FontWeight.w600,
            //                 color: hasMore
            //                     ? NotificationColors.primaryBlue
            //                     : Colors.grey.shade400,
            //               ),
            //             ),
            //           ),
            //         ),
            //       ],
            //     ),
            //   ),
          ],
        ),
      ),
    );
  }
}