import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class CoinBadge extends StatelessWidget {
  final int points;
  final VoidCallback? onTap;

  const CoinBadge({
    super.key,
    required this.points,
    this.onTap,
  });

  static String formatPoints(int value) {
    final str = value.abs().toString();
    final buffer = StringBuffer();
    for (var i = 0; i < str.length; i++) {
      if (i > 0 && (str.length - i) % 3 == 0) {
        buffer.write('.');
      }
      buffer.write(str[i]);
    }
    return value < 0 ? '-${buffer.toString()}' : buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;
    final bg = isDark ? const Color(0xFF3A2A15) : const Color(0xFFFEF3C7);

    return BounceTap(
      enabled: onTap != null,
      pressedScale: 0.92,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: c.accentGold.withValues(alpha: 0.35),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.stars_rounded,
                size: 16,
                color: c.accentGold,
              ),
              const SizedBox(width: 4),
              AnimatedCounterText(
                value: points,
                formatter: formatPoints,
                style: AppTypography.labelBadge(c.accentGold).copyWith(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
