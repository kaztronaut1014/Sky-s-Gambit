import 'package:flutter/material.dart';
import '../../animations/animated_widgets.dart';
import '../../animations/app_motion.dart';
import '../../data/mock_ui_data.dart';
import '../../models/ui_models.dart';
import '../../theme/app_colors.dart';
import '../../theme/app_spacing.dart';
import '../../theme/app_typography.dart';
import '../../widgets/coin_badge.dart';
import '../../widgets/primary_button.dart';

class ConfirmPredictionSheet extends StatefulWidget {
  final MarketItem market;
  final int initialOptionIndex; // 0 = Option A, 1 = Option B
  final ValueChanged<int>? onConfirmed;

  const ConfirmPredictionSheet({
    super.key,
    required this.market,
    required this.initialOptionIndex,
    this.onConfirmed,
  });

  static Future<void> show(
    BuildContext context, {
    required MarketItem market,
    int initialOptionIndex = 0,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => ConfirmPredictionSheet(
        market: market,
        initialOptionIndex: initialOptionIndex,
      ),
    );
  }

  @override
  State<ConfirmPredictionSheet> createState() => _ConfirmPredictionSheetState();
}

class _ConfirmPredictionSheetState extends State<ConfirmPredictionSheet> {
  int _selectedPoints = 100;
  bool _isSubmitting = false;

  static const List<int?> _presetStakes = [50, 100, 250, null]; // null = Tối đa (500)

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    final isOptionA = widget.initialOptionIndex == 0;
    final rawOptionLabel =
        isOptionA ? widget.market.optionALabel : widget.market.optionBLabel;
    final thresholdStr = widget.market.thresholdValue
        .toStringAsFixed(1)
        .replaceAll('.', ',');
    final fullOptionLabel = widget.market.topic == MarketTopic.rain && isOptionA
        ? '$rawOptionLabel (> $thresholdStr ${widget.market.thresholdUnit})'
        : rawOptionLabel;

    final odds =
        isOptionA ? widget.market.optionAOdds : widget.market.optionBOdds;
    final totalPayout = (_selectedPoints * odds).round();
    final netProfit = totalPayout - _selectedPoints;

    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          top: AppSpacing.md,
          bottom: MediaQuery.of(context).viewInsets.bottom + AppSpacing.lg,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: c.borderDefault,
                  borderRadius: BorderRadius.circular(999),
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Title + Balance
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Xác nhận dự đoán',
                  style: AppTypography.h2(c.textPrimary),
                ),
                Text(
                  'Số dư: ${CoinBadge.formatPoints(MockUiData.currentBalance)} đ',
                  style: AppTypography.caption(c.textSecondary).copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Selected option box
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: c.brandSoft,
                borderRadius: AppSpacing.brMd,
                border: Border.all(color: c.brandPrimary, width: 1.4),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      'Phương án: $fullOptionLabel',
                      style: AppTypography.bodyStrong(c.brandPrimary),
                    ),
                  ),
                  Text(
                    '${odds.toStringAsFixed(1)}×',
                    style: AppTypography.numericOdds(c.brandPrimary),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Stake amount display box
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: 14,
              ),
              decoration: BoxDecoration(
                color: c.bgSurfaceAlt,
                borderRadius: AppSpacing.brMd,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Số điểm đặt',
                    style: AppTypography.body(c.textSecondary),
                  ),
                  AnimatedCounterText(
                    value: _selectedPoints,
                    duration: AppMotion.normal,
                    formatter: (v) => '${CoinBadge.formatPoints(v)} điểm',
                    style: AppTypography.h2(c.textPrimary).copyWith(
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.sm),

            // Preset chips: 50 / 100 / 250 / Tối đa
            Row(
              children: _presetStakes.map((preset) {
                final val = preset ?? 500;
                final label = preset != null ? '$preset' : 'Tối đa';
                final selected = _selectedPoints == val;

                return Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      right: preset != null ? AppSpacing.sm : 0,
                    ),
                    child: BounceTap(
                      enabled: !_isSubmitting,
                      pressedScale: 0.91,
                      haptic: true,
                      child: AnimatedScale(
                        scale: selected ? 1.04 : 1.0,
                        duration: AppMotion.fast,
                        curve: AppMotion.bounce,
                        child: InkWell(
                          borderRadius: AppSpacing.brSm,
                          onTap: _isSubmitting
                              ? null
                              : () => setState(() => _selectedPoints = val),
                          child: AnimatedContainer(
                            duration: AppMotion.fast,
                            curve: AppMotion.snappy,
                            height: 36,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: selected ? c.brandSoft : c.bgSurfaceAlt,
                              borderRadius: AppSpacing.brSm,
                              border: Border.all(
                                color: selected ? c.brandPrimary : c.borderDefault,
                                width: selected ? 1.4 : 1,
                              ),
                            ),
                            child: Text(
                              label,
                              style: AppTypography.labelBadge(
                                selected ? c.brandPrimary : c.textSecondary,
                              ).copyWith(fontSize: 12),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: AppSpacing.md),

            // Payout summary green box
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: isDark
                    ? const Color(0xFF102E24)
                    : const Color(0xFFECFDF5),
                borderRadius: AppSpacing.brMd,
                border: Border.all(
                  color: c.statusOpen.withValues(alpha: 0.35),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Tổng nhận về nếu đúng',
                        style: AppTypography.bodyStrong(c.statusOpen),
                      ),
                      AnimatedCounterText(
                        value: totalPayout,
                        duration: AppMotion.normal,
                        formatter: (v) => '${CoinBadge.formatPoints(v)} điểm',
                        style: AppTypography.h2(c.statusOpen).copyWith(
                          fontSize: 17,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  AnimatedCounterText(
                    value: netProfit,
                    duration: AppMotion.normal,
                    popOnChange: false,
                    formatter: (v) =>
                        'Lãi ròng: +${CoinBadge.formatPoints(v)} điểm · Tỷ lệ khóa cố định sau khi xác nhận',
                    style: AppTypography.caption(
                      c.statusOpen.withValues(alpha: 0.9),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Primary submit button (anti double-tap)
            PrimaryButton(
              label:
                  'Xác nhận đặt ${CoinBadge.formatPoints(_selectedPoints)} điểm',
              isLoading: _isSubmitting,
              loadingLabel: 'Đang ghi nhận...',
              onPressed: () async {
                setState(() => _isSubmitting = true);
                await Future<void>.delayed(const Duration(milliseconds: 650));
                if (!context.mounted) return;
                Navigator.of(context).pop();
                widget.onConfirmed?.call(_selectedPoints);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      'Đã ghi nhận đặt $_selectedPoints điểm cho "$fullOptionLabel" (${odds.toStringAsFixed(1)}×)',
                    ),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
            ),
            const SizedBox(height: AppSpacing.sm),

            Center(
              child: Text(
                'Điểm ảo nội bộ · Không quy đổi tiền thật',
                style: AppTypography.caption(c.textSecondary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
