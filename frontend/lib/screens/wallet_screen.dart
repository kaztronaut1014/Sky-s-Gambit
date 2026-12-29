import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/coin_badge.dart';

class WalletScreen extends StatefulWidget {
  const WalletScreen({super.key});

  @override
  State<WalletScreen> createState() => _WalletScreenState();
}

class _WalletScreenState extends State<WalletScreen> {
  int _balance = MockUiData.currentBalance;
  int _adsRemaining = 2;
  int _rewardBurstCount = 0;
  late List<LedgerEntry> _ledger;

  @override
  void initState() {
    super.initState();
    _ledger = List.of(MockUiData.ledgerEntries);
  }

  void _watchRewardedAd() {
    if (_adsRemaining <= 0) return;
    setState(() {
      _adsRemaining -= 1;
      _balance += 50;
      _rewardBurstCount += 1;
      _ledger.insert(
        0,
        LedgerEntry(
          id: 'led-ad-${DateTime.now().millisecondsSinceEpoch}',
          title: 'Thưởng xem quảng cáo',
          subtitle: 'Xác thực server · lượt ${3 - _adsRemaining}/3 · Vừa xong',
          deltaPoints: 50,
        ),
      );
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Đã cộng +50 điểm thưởng xem quảng cáo vào PointLedger!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;
    final heroTextColor = isDark ? const Color(0xFF061320) : Colors.white;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Text(
              'Ví điểm ảo',
              style: AppTypography.h1(c.textPrimary),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Balance Hero Card with ShimmerSweep + reward confetti burst
            CelebrationConfetti(
              triggerCount: _rewardBurstCount,
              child: StaggeredEntrance(
                index: 0,
                child: ShimmerSweep(
                  borderRadius: AppSpacing.brLg,
                  period: const Duration(milliseconds: 2600),
                  child: Container(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    decoration: BoxDecoration(
                      color: c.brandPrimary,
                      borderRadius: AppSpacing.brLg,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Tổng số dư khả dụng',
                              style: AppTypography.caption(
                                heroTextColor.withValues(alpha: 0.85),
                              ),
                            ),
                            if (_rewardBurstCount > 0)
                              TweenAnimationBuilder<double>(
                                key: ValueKey('float-$_rewardBurstCount'),
                                tween: Tween(begin: 0.0, end: 1.0),
                                duration: const Duration(milliseconds: 1500),
                                curve: Curves.easeOutCubic,
                                builder: (context, t, child) {
                                  final alpha = t < 0.7
                                      ? 1.0
                                      : ((1.0 - t) / 0.3).clamp(0.0, 1.0);
                                  return Opacity(
                                    opacity: alpha,
                                    child: Transform.translate(
                                      offset: Offset(0, -26 * t),
                                      child: child,
                                    ),
                                  );
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 3,
                                  ),
                                  decoration: BoxDecoration(
                                    color: c.accentGold,
                                    borderRadius: BorderRadius.circular(999),
                                  ),
                                  child: Text(
                                    '+50 điểm!',
                                    style: AppTypography.labelBadge(
                                      const Color(0xFF061320),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Row(
                          children: [
                            FloatingBob(
                              distance: 3,
                              child: Icon(
                                Icons.stars_rounded,
                                color: heroTextColor,
                                size: 32,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.sm),
                            AnimatedCounterText(
                              value: _balance,
                              animateFromZeroOnInit: true,
                              duration: AppMotion.slow,
                              formatter: (v) =>
                                  '${CoinBadge.formatPoints(v)} điểm',
                              style: AppTypography.displayBalance(heroTextColor),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Trợ cấp định kỳ: tự động +200 điểm khi số dư < 50',
                          style: AppTypography.caption(
                            heroTextColor.withValues(alpha: 0.9),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Optional Rewarded Ad Card
            StaggeredEntrance(
              index: 1,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: c.bgSurface,
                  borderRadius: AppSpacing.brLg,
                  border: Border.all(color: c.borderDefault),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: isDark
                            ? const Color(0xFF3A2A15)
                            : const Color(0xFFFEF3C7),
                        borderRadius: AppSpacing.brMd,
                      ),
                      child: Icon(
                        Icons.ondemand_video_rounded,
                        color: c.accentGold,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Xem quảng cáo +50 điểm',
                            style: AppTypography.bodyStrong(c.textPrimary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Tùy chọn · Còn $_adsRemaining/3 lượt hôm nay',
                            style: AppTypography.caption(c.textSecondary),
                          ),
                        ],
                      ),
                    ),
                    BounceTap(
                      enabled: _adsRemaining > 0,
                      pressedScale: 0.91,
                      haptic: true,
                      child: OutlinedButton(
                        onPressed: _adsRemaining > 0 ? _watchRewardedAd : null,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: c.brandPrimary,
                          backgroundColor: c.brandSoft,
                          side: BorderSide.none,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(999),
                          ),
                        ),
                        child: Text(
                          _adsRemaining > 0 ? 'Xem' : 'Hết lượt',
                          style: AppTypography.labelBadge(
                            _adsRemaining > 0 ? c.brandPrimary : c.textSecondary,
                          ).copyWith(fontSize: 12),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.xl),

            // PointLedger Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Lịch sử sổ cái (PointLedger)',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                Text(
                  'Mới nhất',
                  style: AppTypography.caption(c.textSecondary),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            Container(
              decoration: BoxDecoration(
                color: c.bgSurface,
                borderRadius: AppSpacing.brLg,
                border: Border.all(color: c.borderDefault),
              ),
              child: Column(
                children: List.generate(_ledger.length, (index) {
                  final entry = _ledger[index];
                  final isPositive = entry.deltaPoints >= 0;
                  final deltaText = isPositive
                      ? '+${CoinBadge.formatPoints(entry.deltaPoints)}'
                      : CoinBadge.formatPoints(entry.deltaPoints);
                  final deltaColor =
                      isPositive ? c.statusOpen : c.statusError;

                  return StaggeredEntrance(
                    key: ValueKey(entry.id),
                    index: index,
                    offset: const Offset(0, 12),
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(AppSpacing.lg),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      entry.title,
                                      style: AppTypography.bodyStrong(
                                        c.textPrimary,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      entry.subtitle,
                                      style: AppTypography.caption(
                                        c.textSecondary,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Text(
                                deltaText,
                                style: AppTypography.numericOdds(deltaColor),
                              ),
                            ],
                          ),
                        ),
                        if (index < _ledger.length - 1)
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
    );
  }
}
