import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class ResearchBarChart extends StatefulWidget {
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
  State<ResearchBarChart> createState() => _ResearchBarChartState();
}

class _ResearchBarChartState extends State<ResearchBarChart>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  Timer? _startTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _startTimer = Timer(const Duration(milliseconds: 140), () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void didUpdateWidget(covariant ResearchBarChart oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.points != widget.points ||
        oldWidget.threshold != widget.threshold) {
      _startTimer?.cancel();
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _startTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final values = widget.points.map((e) => e.value).toList();
    final minVal = values.isEmpty ? 0.0 : values.reduce(math.min);
    final maxVal = values.isEmpty
        ? widget.threshold * 1.5
        : math.max(values.reduce(math.max), widget.threshold) * 1.15;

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
                  widget.title,
                  style: AppTypography.bodyStrong(c.textPrimary),
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 132,
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                const chartHeight = 100.0;
                final thresholdRatio =
                    ((widget.threshold - baseFloor) / span).clamp(0.08, 0.92);
                final thresholdBottom = 24.0 + chartHeight * thresholdRatio;
                final lineProgress = const Interval(
                  0.15,
                  0.75,
                  curve: AppMotion.snappy,
                ).transform(_controller.value);
                final badgeOpacity = const Interval(
                  0.55,
                  1.0,
                  curve: Curves.easeOut,
                ).transform(_controller.value);

                return Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // Dashed threshold line sweeps left -> right
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: thresholdBottom,
                      child: CustomPaint(
                        painter: _DashedLinePainter(
                          color: c.statusWarn,
                          progress: lineProgress,
                        ),
                        child: const SizedBox(height: 1),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: thresholdBottom + 4,
                      child: Opacity(
                        opacity: badgeOpacity,
                        child: Transform.translate(
                          offset: Offset(8 * (1 - badgeOpacity), 0),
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
                              'Ngưỡng ${widget.threshold.toStringAsFixed(1).replaceAll('.', ',')} ${widget.unit}',
                              style: AppTypography.labelBadge(c.statusWarn)
                                  .copyWith(fontSize: 10),
                            ),
                          ),
                        ),
                      ),
                    ),

                    // Staggered springy growing bars
                    Positioned.fill(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: List.generate(widget.points.length, (index) {
                          final pt = widget.points[index];
                          final ratio =
                              ((pt.value - baseFloor) / span).clamp(0.08, 1.0);
                          final targetBarH = chartHeight * ratio;
                          final above = pt.value > widget.threshold;

                          final start = (index * 0.1).clamp(0.0, 0.5);
                          final end = (start + 0.55).clamp(0.0, 1.0);
                          final barT = Interval(
                            start,
                            end,
                            curve: AppMotion.bounce,
                          ).transform(_controller.value);
                          final barH = (targetBarH * barT).clamp(0.0, chartHeight);
                          final labelAlpha = Interval(
                            (start + 0.25).clamp(0.0, 0.9),
                            end,
                            curve: Curves.easeOut,
                          ).transform(_controller.value);

                          return Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Opacity(
                                opacity: labelAlpha.clamp(0.0, 1.0),
                                child: Text(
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
                              ),
                              const SizedBox(height: 4),
                              ShimmerSweep(
                                enabled: above,
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(6),
                                ),
                                child: Container(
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
                              ),
                              const SizedBox(height: 6),
                              Text(
                                pt.label,
                                style: AppTypography.caption(c.textSecondary),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          Text(
            widget.sourceNote,
            style: AppTypography.caption(c.textSecondary),
          ),
        ],
      ),
    );
  }
}

class _DashedLinePainter extends CustomPainter {
  final Color color;
  final double progress;

  _DashedLinePainter({required this.color, this.progress = 1.0});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.2;

    const dashWidth = 5.0;
    const dashSpace = 4.0;
    final maxWidth = size.width * progress.clamp(0.0, 1.0);
    double startX = 0;
    while (startX < maxWidth) {
      canvas.drawLine(
        Offset(startX, 0),
        Offset(math.min(startX + dashWidth, maxWidth), 0),
        paint,
      );
      startX += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant _DashedLinePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.progress != progress;
}
