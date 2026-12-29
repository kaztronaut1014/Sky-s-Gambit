import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class ResearchBarChart extends StatelessWidget {
  final List<BarPoint> points;
  final double threshold;
  final String unit;
  final String title;
  final String sourceNote;

  const ResearchBarChart({
    super.key,
    required this.points,
    required this.threshold,
    required this.unit,
    required this.title,
    required this.sourceNote,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final values = points.map((e) => e.value).toList();
    final minVal = values.isEmpty ? 0.0 : values.reduce(math.min);
    final maxVal = values.isEmpty
        ? threshold * 1.5
        : math.max(values.reduce(math.max), threshold) * 1.15;

    // For temperature/AQI where values cluster high (e.g. 33..35°C), adjust floor
    final baseFloor = minVal > 20 ? (minVal - 2.0).clamp(0.0, minVal) : 0.0;
    final span = math.max(maxVal - baseFloor, 1.0);

    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: AppSpacing.brLg,
        border: Border.all(color: c.borderDefault),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.analytics_outlined,
                size: 18,
                color: c.brandPrimary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  title,
                  style: AppTypography.bodyStrong(c.textPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 132,
            child: LayoutBuilder(
              builder: (context, constraints) {
                const chartHeight = 100.0;
                final thresholdRatio =
                    ((threshold - baseFloor) / span).clamp(0.08, 0.92);
                final thresholdBottom = 24.0 + chartHeight * thresholdRatio;

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Dashed threshold line
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: thresholdBottom,
                      child: CustomPaint(
                        painter: _DashedLinePainter(color: c.statusWarn),
                        child: const SizedBox(height: 1),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: thresholdBottom + 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: c.bgSurface,
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          'Ngưỡng ${threshold.toStringAsFixed(1).replaceAll('.', ',')} $unit',
                          style: AppTypography.labelBadge(c.statusWarn)
                              .copyWith(fontSize: 10),
                        ),
                      ),
                    ),

                    // Bars row
                    Positioned.fill(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: points.map((pt) {
                          final ratio =
                              ((pt.value - baseFloor) / span).clamp(0.08, 1.0);
                          final barH = chartHeight * ratio;
                          final above = pt.value > threshold;

                          return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                pt.value
                                    .toStringAsFixed(1)
                                    .replaceAll('.', ','),
                                style: AppTypography.caption(
                                  above ? c.brandPrimary : c.textSecondary,
                                ).copyWith(
                                  fontSize: 10,
                                  fontWeight: above
                                      ? FontWeight.w700
                                      : FontWeight.w400,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Container(
                                width: 28,
                                height: barH,
                                decoration: BoxDecoration(
                                  color: above
                                      ? c.brandPrimary
                                      : c.brandPrimary.withValues(alpha: 0.32),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(6),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                pt.label,
                                style: AppTypography.caption(c.textSecondary),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            sourceNote,
            style: AppTypography.caption(c.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;

  _DashedLinePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2;

    const dashWidth = 5.0;
    const dashSpace = 4.0;
    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(math.min(startX + dashWidth, size.width), 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color;
}
