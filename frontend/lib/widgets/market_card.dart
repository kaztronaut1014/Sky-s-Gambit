import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'status_badge.dart';
import 'topic_tag.dart';

class MarketCard extends StatelessWidget {
  final MarketItem market;
  final int? selectedOptionIndex; // 0 = Option A, 1 = Option B
  final VoidCallback? onCardTap;
  final ValueChanged<int>? onOptionTap;

  const MarketCard({
    super.key,
    required this.market,
    this.selectedOptionIndex,
    this.onCardTap,
    this.onOptionTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isOpen = market.status == MarketStatus.open;

    return BounceTap(
      enabled: onCardTap != null,
      pressedScale: 0.982,
      child: Container(
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: AppSpacing.brLg,
          border: Border.all(color: c.borderDefault),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: AppSpacing.brLg,
            onTap: onCardTap,
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header row: TopicTag + StatusBadge + Countdown
                  Row(
                    children: [
                      TopicTag(
                        topic: market.topic,
                        regionLabel: market.regionShort,
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      StatusBadge(status: market.status),
                      const Spacer(),
                      Text(
                        market.countdownOrTime,
                        style: AppTypography.labelBadge(
                          isOpen ? c.statusWarn : c.textSecondary,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Question
                  Text(
                    market.question,
                    style: AppTypography.titleCard(c.textPrimary),
                  ),
                  const SizedBox(height: AppSpacing.sm),

                  // Station caption
                  Text(
                    market.stationInfo,
                    style: AppTypography.caption(c.textSecondary),
                  ),

                  if (isOpen) ...[
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(
                          child: _OddsOptionButton(
                            label: market.optionALabel,
                            odds: market.optionAOdds,
                            isHighlighted: (selectedOptionIndex ?? 0) == 0,
                            onTap: () => onOptionTap?.call(0),
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _OddsOptionButton(
                            label: market.optionBLabel,
                            odds: market.optionBOdds,
                            isHighlighted: selectedOptionIndex == 1,
                            onTap: () => onOptionTap?.call(1),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OddsOptionButton extends StatelessWidget {
  final String label;
  final double odds;
  final bool isHighlighted;
  final VoidCallback? onTap;

  const _OddsOptionButton({
    required this.label,
    required this.odds,
    required this.isHighlighted,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return BounceTap(
      pressedScale: 0.93,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brMd,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.snappy,
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          decoration: BoxDecoration(
            color: isHighlighted ? c.brandSoft : c.bgSurfaceAlt,
            borderRadius: AppSpacing.brMd,
            border: Border.all(
              color: isHighlighted ? c.brandPrimary : Colors.transparent,
              width: 1.4,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  label,
                  overflow: TextOverflow.ellipsis,
                  style: AppTypography.bodyStrong(
                    isHighlighted ? c.brandPrimary : c.textPrimary,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              Text(
                '${odds.toStringAsFixed(1)}×',
                style: AppTypography.numericOdds(
                  isHighlighted ? c.brandPrimary : c.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
