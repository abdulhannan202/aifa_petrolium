import 'package:fbrinvoices/Views/FBRStatus%20Screen/repo/fbrrepo.dart';
import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/LiveBadge.dart';
import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/colorsfbr.dart';

import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/herocard.dart';
import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/hourlysubmission.dart';
import 'package:fbrinvoices/Views/FBRStatus%20Screen/widgets/singlestatus.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../Dashboard/repo/fbrcountrepo.dart';
import 'models/statuscard.dart';





// ─── MODELS ───────────────────────────────────────────────────────────────────



// ─── REPOSITORY ───────────────────────────────────────────────────────────────



// ─── WIDGETS ──────────────────────────────────────────────────────────────────

/// "• Live" green badge



/// Hero blue card: Total Processed


/// Single status card (Approved / Pending / Failed / Rejected)

/// 2×2 grid of status cards
// class StatusGrid extends StatelessWidget {
//   final List<StatusCardModel> cards;
//
//   const StatusGrid({super.key, required this.cards});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Row(
//           children: [
//             Expanded(child: StatusCard(data: cards[0])),
//             const SizedBox(width: 14),
//             Expanded(child: StatusCard(data: cards[1])),
//           ],
//         ),
//         const SizedBox(height: 14),
//         Row(
//           children: [
//             Expanded(child: StatusCard(data: cards[2])),
//             const SizedBox(width: 14),
//             Expanded(child: StatusCard(data: cards[3])),
//           ],
//         ),
//       ],
//     );
//   }
// }

/// Hourly Submissions card (peek at bottom)


/// Bottom nav item

// ─── MAIN SCREEN ──────────────────────────────────────────────────────────────

class FbrStatusScreen extends StatefulWidget {
  const FbrStatusScreen({super.key});

  @override
  State<FbrStatusScreen> createState() => _FbrStatusScreenState();
}

class _FbrStatusScreenState extends State<FbrStatusScreen> {
  int _navIndex = 2; // FBR is active
  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((timestamp){
      Provider.of<Fbrcountrepo>(context,listen: false).getStatusCount();

    });
    // TODO: implement initState
    super.initState();
  }
  @override
  Widget build(BuildContext context) {

    final provider1 = Provider.of<Fbrcountrepo>(context);
    final approved =
        provider1.approved;

    final created =
        provider1.created;

    final pending =
       provider1.pending;

    final totalInvoices = approved + created + pending;

    String getPercentage(int value) {
      if (totalInvoices == 0) return "0%";
      return "${((value / totalInvoices) * 100).toStringAsFixed(1)}%";
    }
    final List<StatusCardModel> statusCards = [
      StatusCardModel(
        icon: Icons.check_rounded,
        iconColor: FBRColors.green,
        iconBg: FBRColors.greenBg,
        number: '${provider1.approved}',
        label: 'Approved',
        // percent: getPercentage(approved),
        percentColor: FBRColors.greenText,
        percentBg: FBRColors.white,
        percentUp: false,
      ),
      StatusCardModel(
        icon: Icons.add_circle_outline_rounded,
        iconColor: FBRColors.blue,
        iconBg: FBRColors.blueBg,
        number: '${provider1.created}',
        label: 'Created',
        // percent:  getPercentage(created),
        percentColor: FBRColors.amberText,
        percentBg: FBRColors.white,
        percentUp: false,
      ),
      StatusCardModel(
        icon: Icons.access_time_rounded,
        iconColor: FBRColors.amber,
        iconBg: FBRColors.amberBg,
        number: '${provider1.pending}',
        label: 'Pending',
        // percent:  getPercentage(pending),
        percentColor: FBRColors.redText,
        percentBg: FBRColors.white,
        percentUp: false,
      ),

    ];
    final cards = statusCards;

    return Scaffold(
      backgroundColor: FBRColors.bg,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),

              // ── Top bar ──────────────────────────────────────────
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Real-time Monitoring',
                        style: TextStyle(
                          fontSize: 13,
                          color: FBRColors.textGrey,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'FBR Status',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: FBRColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const LiveBadge(),
                ],
              ),

              const SizedBox(height: 12),


              // ── Hero card ────────────────────────────────────────
               HeroCard(value: totalInvoices,percentagesucess: getPercentage(approved),   lastSync: DateTime.now(), ),

              const SizedBox(height: 16),


              // ── 2×2 Status grid ──────────────────────────────────
                StatusGrid(cards: cards),

              const SizedBox(height: 16),


              // ── Hourly submissions ───────────────────────────────
              const HourlySubmissionsCard(),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),


    );
  }
}
class StatusGrid extends StatelessWidget {
  final List<StatusCardModel> cards;

  const StatusGrid({super.key, required this.cards});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: StatusCard(data: cards[0])),
            const SizedBox(width: 14),
            Expanded(child: StatusCard(data: cards[1])),
          ],
        ),
        const SizedBox(height: 14),
        Row(

          children: [
            Expanded(child: StatusCard(data: cards[2])),
            const SizedBox(width: 14),
            Expanded(child: SizedBox()),
          ],
        ),
      ],
    );
  }
}