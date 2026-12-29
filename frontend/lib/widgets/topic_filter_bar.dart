import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class TopicFilterBar extends StatelessWidget {
  final MarketTopic? selectedTopic; // null = Tất cả
  final ValueChanged<MarketTopic?> onSelected;

  const TopicFilterBar({
    super.key,
    required this.selectedTopic,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    final chips = <(String, MarketTopic?)>[
      ('Tất cả', null),
      ('Mưa', MarketTopic.rain),
      ('Nhiệt độ', MarketTopic.temp),
      ('PM2.5', MarketTopic.aqi),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: chips.map((entry) {
          final isSelected = selectedTopic == entry.$2;
          final bg = isSelected ? c.brandPrimary : c.bgSurfaceAlt;
          final fg = isSelected
              ? (isDark ? const Color(0xFF061320) : Colors.white)
              : c.textSecondary;

          return Padding(
            padding: const EdgeInsets.only(right: AppSpacing.sm),
            child: BounceTap(
              pressedScale: 0.92,
              haptic: true,
              child: AnimatedScale(
                scale: isSelected ? 1.04 : 1.0,
                duration: AppMotion.fast,
                curve: AppMotion.bounce,
                child: InkWell(
                  borderRadius: BorderRadius.circular(999),
                  onTap: () => onSelected(entry.$2),
                  child: AnimatedContainer(
                    duration: AppMotion.fast,
                    curve: AppMotion.snappy,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(999),
                      border: Border.all(
                        color: isSelected ? c.brandPrimary : c.borderDefault,
                      ),
                      boxShadow: isSelected
                          ? [
                              BoxShadow(
                                color: c.brandPrimary.withValues(alpha: 0.25),
                                blurRadius: 8,
                                offset: const Offset(0, 3),
                              ),
                            ]
                          : const [],
                    ),
                    child: AnimatedDefaultTextStyle(
                      duration: AppMotion.fast,
                      style: AppTypography.labelBadge(fg).copyWith(fontSize: 12),
                      child: Text(entry.$1),
                    ),
                  ),
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }
}
