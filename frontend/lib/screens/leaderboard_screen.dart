import 'dart:async';
import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  bool _isSeason = false;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final entries = MockUiData.leaderboard;
    final top1 = entries.firstWhere((e) => e.rank == 1);
    final top2 = entries.firstWhere((e) => e.rank == 2);
    final top3 = entries.firstWhere((e) => e.rank == 3);
    final rest = entries
        .where((e) => e.rank > 3 && !e.isCurrentUser)
        .toList();
    final me = entries.firstWhere((e) => e.isCurrentUser);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Bảng xếp hạng'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: [
                // Period switcher: Tuần này / Mùa
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: c.bgSurfaceAlt,
                    borderRadius: AppSpacing.brMd,
                    border: Border.all(color: c.borderDefault),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _PeriodTab(
                          label: 'Tuần này',
                          selected: !_isSeason,
                          onTap: () => setState(() => _isSeason = false),
                        ),
                      ),
                      Expanded(
                        child: _PeriodTab(
                          label: 'Mùa Q4',
                          selected: _isSeason,
                          onTap: () => setState(() => _isSeason = true),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Center(
                  child: Text(
                    'Xếp theo % dự đoán chính xác (tối thiểu 5 phiên)',
                    style: AppTypography.caption(c.textSecondary),
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Podium Top 2 - Top 1 - Top 3 (staggered rise after route settles)
                Row(
                  key: ValueKey('podium-$_isSeason'),
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _PodiumColumn(
                        entry: top2,
                        podiumHeight: 88,
                        highlightGold: false,
                        delay: const Duration(milliseconds: 240),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _PodiumColumn(
                        entry: top1,
                        podiumHeight: 116,
                        highlightGold: true,
                        delay: const Duration(milliseconds: 380),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _PodiumColumn(
                        entry: top3,
                        podiumHeight: 74,
                        highlightGold: false,
                        delay: const Duration(milliseconds: 120),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.xl),

                // Ranks #4..#7
                Container(
                  decoration: BoxDecoration(
                    color: c.bgSurface,
                    borderRadius: AppSpacing.brLg,
                    border: Border.all(color: c.borderDefault),
                  ),
                  child: Column(
                    children: List.generate(rest.length, (index) {
                      final item = rest[index];
                      return StaggeredEntrance(
                        key: ValueKey('rank-$_isSeason-${item.rank}'),
                        index: index + 2,
                        offset: const Offset(0, 12),
                        child: Column(
                          children: [
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppSpacing.lg,
                                vertical: 14,
                              ),
                              child: Row(
                                children: [
                                  SizedBox(
                                    width: 34,
                                    child: Text(
                                      '#${item.rank}',
                                      style: AppTypography.bodyStrong(
                                        c.textSecondary,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      '${item.displayName} · ${item.sessionsCount} phiên',
                                      style: AppTypography.bodyStrong(
                                        c.textPrimary,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    '${item.accuracyPercent}%',
                                    style: AppTypography.numericOdds(
                                      c.brandPrimary,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (index < rest.length - 1)
                              Divider(height: 1, color: c.borderDefault),
                          ],
                        ),
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),

          // Sticky bottom current user rank bar
          StaggeredEntrance(
            index: 3,
            offset: const Offset(0, 24),
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: c.bgSurface,
                border: Border(top: BorderSide(color: c.borderDefault)),
              ),
              child: SafeArea(
                top: false,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: c.brandSoft,
                    borderRadius: AppSpacing.brMd,
                    border: Border.all(color: c.brandPrimary),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Hạng của bạn: #${me.rank} · ${me.sessionsCount} phiên',
                        style: AppTypography.bodyStrong(c.brandPrimary),
                      ),
                      Text(
                        '${me.accuracyPercent}%',
                        style: AppTypography.numericOdds(c.brandPrimary),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PeriodTab extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _PeriodTab({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return BounceTap(
      pressedScale: 0.95,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brSm,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.snappy,
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? c.bgSurface : Colors.transparent,
            borderRadius: AppSpacing.brSm,
          ),
          child: AnimatedDefaultTextStyle(
            duration: AppMotion.fast,
            style: AppTypography.bodyStrong(
              selected ? c.textPrimary : c.textSecondary,
            ),
            child: Text(label),
          ),
        ),
      ),
    );
  }
}

class _PodiumColumn extends StatefulWidget {
  final LeaderboardEntry entry;
  final double podiumHeight;
  final bool highlightGold;
  final Duration delay;

  const _PodiumColumn({
    required this.entry,
    required this.podiumHeight,
    required this.highlightGold,
    this.delay = Duration.zero,
  });

  @override
  State<_PodiumColumn> createState() => _PodiumColumnState();
}

class _PodiumColumnState extends State<_PodiumColumn>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _heightFactor;
  late final Animation<double> _fade;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.slow,
    );
    _heightFactor = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.bounce,
    );
    _fade = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(widget.delay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    final boxBg = widget.highlightGold
        ? (isDark ? const Color(0xFF3A2A15) : const Color(0xFFFEF3C7))
        : c.bgSurface;
    final boxBorder = widget.highlightGold ? c.accentGold : c.borderDefault;
    final accent = widget.highlightGold ? c.accentGold : c.brandPrimary;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final currentH =
            (widget.podiumHeight * _heightFactor.value).clamp(0.0, widget.podiumHeight * 1.08);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Opacity(
              opacity: _fade.value.clamp(0.0, 1.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (widget.highlightGold)
                    FloatingBob(
                      distance: 3.5,
                      duration: const Duration(milliseconds: 1800),
                      child: Icon(
                        Icons.workspace_premium_rounded,
                        color: c.accentGold,
                        size: 26,
                      ),
                    ),
                  Text(
                    widget.entry.displayName,
                    style: AppTypography.bodyStrong(c.textPrimary),
                  ),
                  Text(
                    '${(widget.entry.accuracyPercent * _fade.value).round()}%',
                    style: AppTypography.numericOdds(accent),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            ShimmerSweep(
              enabled: widget.highlightGold,
              gleamColor: c.accentGold,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppSpacing.radiusMd),
              ),
              child: Container(
                height: currentH,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: boxBg,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(AppSpacing.radiusMd),
                  ),
                  border: Border.all(
                    color: boxBorder,
                    width: widget.highlightGold ? 1.6 : 1,
                  ),
                ),
                child: currentH > 28
                    ? Text(
                        '#${widget.entry.rank}',
                        style: AppTypography.h1(accent),
                      )
                    : const SizedBox.shrink(),
              ),
            ),
          ],
        );
      },
    );
  }
}
