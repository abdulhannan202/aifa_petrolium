import 'package:flutter/material.dart';
import 'dart:math' as math;

import '../../../Constraints/Constfonts.dart';
import '../Models/invoicesmodeltaxdb.dart';

// ─────────────────────────────────────────────
// APP COLORS
// ─────────────────────────────────────────────
class AppColors {
  static const white = Color(0xFFFFFFFF);
  static const background = Color(0xFFF0F4FF);
  static const textDark = Color(0xFF0D1B3E);
  static const textGrey = Color(0xFF8A94A6);
  static const green = Color(0xFF12B76A);
  static const blue = Color(0xFF3B5BDB);
  static const purple = Color(0xFF7C3AED);
}

// ─────────────────────────────────────────────
// DATA MODEL
// ─────────────────────────────────────────────
class TaxSegment {
  final String label;
  final double percentage; // 0–100
  final Color color;

  const TaxSegment({
    required this.label,
    required this.percentage,
    required this.color,
  });
}

// ─────────────────────────────────────────────
// DONUT PAINTER
// ─────────────────────────────────────────────
class _DonutPainter extends CustomPainter {
  final List<TaxSegment> segments;
  final double strokeWidth;

  const _DonutPainter({
    required this.segments,
    this.strokeWidth = 28,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - strokeWidth / 2;

    // Background ring
    final bgPaint = Paint()
      ..color = Colors.grey.shade300
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, bgPaint);

    const startAngle = -math.pi / 2;
    double sweep = 0;

    for (final seg in segments) {
      if (seg.percentage <= 0) continue;

      final sweepAngle =
          2 * math.pi * (seg.percentage / 100);

      final paint = Paint()
        ..color = seg.color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle + sweep,
        sweepAngle - 0.03,
        false,
        paint,
      );

      sweep += sweepAngle;
    }
  }

  @override
  bool shouldRepaint(_DonutPainter oldDelegate) {
    return oldDelegate.segments != segments;
  }
}

// ─────────────────────────────────────────────
// TAX DISTRIBUTION CARD
// ─────────────────────────────────────────────
class TaxDistributionCard extends StatelessWidget {
  InvoiceSummaryData data;

   TaxDistributionCard({
    required this.data,
    super.key,
  });

  List<TaxSegment> get segments => [
    TaxSegment(
      label: 'Sales Tax',
      percentage: data.salesTaxPercent ?? 0,
      color: ((data.salesTaxPercent ?? 0) > 0)
          ? const Color(0xFF3B5BDB)
          : Colors.grey.shade400,
    ),
    TaxSegment(
      label: 'FED Tax',
      percentage: (data.fedPercent ?? 0).toDouble(),
      color: ((data.fedPercent ?? 0) > 0)
          ? const Color(0xFF12B76A)
          : Colors.grey.shade400,
    ),
    TaxSegment(
      label: 'Further Tax',
      percentage: (data.furtherTaxPercent ?? 0).toDouble(),
      color: ((data.furtherTaxPercent ?? 0) > 0)
          ? const Color(0xFF7C3AED)
          : Colors.grey.shade400,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 22),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// Heading
          const Text(
            "Tax Distribution",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 20),

          /// Donut Chart
          Center(
            child: SizedBox(
              width: 130,
              height: 130,
              child: CustomPaint(
                painter: _DonutPainter(
                  segments: segments,
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// Legend
          Column(
            children: segments
                .map(
                  (seg) => _LegendRow(
                segment: seg,
              ),
            )
                .toList(),
          ),
        ],
      ),
    );
  }
}
// ─────────────────────────────────────────────
// LEGEND ROW
// ─────────────────────────────────────────────
class _LegendRow extends StatelessWidget {
  final TaxSegment segment;
  const _LegendRow({required this.segment});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          // Dot
          Container(
            width: 10,
            height: 10,
            decoration: BoxDecoration(
              color: segment.color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          // Label
          Expanded(
            child: Text(
              segment.label,
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textGrey,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          // Percentage
          Text(
            '${segment.percentage.toInt()}%',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: AppColors.textDark,
            ),
          ),
        ],
      ),
    );
  }
}
// ─────────────────────────────────────────────
