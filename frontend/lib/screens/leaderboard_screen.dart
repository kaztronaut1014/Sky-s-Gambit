import 'package:flutter/material.dart';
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

                // Podium Top 2 - Top 1 - Top 3
                Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Expanded(
                      child: _PodiumColumn(
                        entry: top2,
                        podiumHeight: 88,
                        highlightGold: false,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _PodiumColumn(
                        entry: top1,
                        podiumHeight: 116,
                        highlightGold: true,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: _PodiumColumn(
                        entry: top3,
                        podiumHeight: 74,
                        highlightGold: false,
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
                      return Column(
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
                      );
                    }),
                  ),
                ),
              ],
            ),
          ),

          // Sticky bottom current user rank bar
          Container(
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
    return InkWell(
      onTap: onTap,
      borderRadius: AppSpacing.brSm,
      child: Container(
        height: 36,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? c.bgSurface : Colors.transparent,
          borderRadius: AppSpacing.brSm,
        ),
        child: Text(
          label,
          style: AppTypography.bodyStrong(
            selected ? c.textPrimary : c.textSecondary,
          ),
        ),
      ),
    );
  }
}

class _PodiumColumn extends StatelessWidget {
  final LeaderboardEntry entry;
  final double podiumHeight;
  final bool highlightGold;

  const _PodiumColumn({
    required this.entry,
    required this.podiumHeight,
    required this.highlightGold,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    final boxBg = highlightGold
        ? (isDark ? const Color(0xFF3A2A15) : const Color(0xFFFEF3C7))
        : c.bgSurface;
    final boxBorder = highlightGold ? c.accentGold : c.borderDefault;
    final accent = highlightGold ? c.accentGold : c.brandPrimary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (highlightGold)
          Icon(Icons.workspace_premium_rounded, color: c.accentGold, size: 24),
        Text(
          entry.displayName,
          style: AppTypography.bodyStrong(c.textPrimary),
        ),
        Text(
          '${entry.accuracyPercent}%',
          style: AppTypography.numericOdds(accent),
        ),
        const SizedBox(height: AppSpacing.sm),
        Container(
          height: podiumHeight,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: boxBg,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(AppSpacing.radiusMd),
            ),
            border: Border.all(color: boxBorder, width: highlightGold ? 1.6 : 1),
          ),
          child: Text(
            '#${entry.rank}',
            style: AppTypography.h1(accent),
          ),
        ),
      ],
    );
  }
}
