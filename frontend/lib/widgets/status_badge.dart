import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class StatusBadge extends StatelessWidget {
  final MarketStatus status;
  final bool showVietnameseLabel;

  const StatusBadge({
    super.key,
    required this.status,
    this.showVietnameseLabel = false,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    late final Color fg;
    late final Color bg;
    late final String code;
    late final String viLabel;

    switch (status) {
      case MarketStatus.open:
        fg = c.statusOpen;
        bg = isDark ? const Color(0xFF143528) : const Color(0xFFDCFCE7);
        code = 'OPEN';
        viLabel = 'Đang mở';
      case MarketStatus.locked:
        fg = c.statusWarn;
        bg = isDark ? const Color(0xFF3A2A15) : const Color(0xFFFEF3C7);
        code = 'LOCKED';
        viLabel = 'Đã khóa';
      case MarketStatus.resolving:
        fg = c.statusWarn;
        bg = isDark ? const Color(0xFF3A2A15) : const Color(0xFFFEF3C7);
        code = 'RESOLVING';
        viLabel = 'Đang chốt';
      case MarketStatus.settled:
        fg = c.brandPrimary;
        bg = isDark ? const Color(0xFF0C2D48) : const Color(0xFFE0F2FE);
        code = 'SETTLED';
        viLabel = 'Đã chốt';
      case MarketStatus.voided:
        fg = c.statusNeutral;
        bg = isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0);
        code = 'VOID';
        viLabel = 'Hoàn điểm';
      case MarketStatus.draft:
        fg = c.statusNeutral;
        bg = isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0);
        code = 'DRAFT';
        viLabel = 'Bản nháp';
    }

    final text = showVietnameseLabel ? '$code · $viLabel' : code;
    final isLive =
        status == MarketStatus.open || status == MarketStatus.resolving;

    return AnimatedContainer(
      duration: AppMotion.normal,
      curve: AppMotion.snappy,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          PulseDot(
            color: fg,
            size: 6,
            animate: isLive,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: AppTypography.labelBadge(fg),
          ),
        ],
      ),
    );
  }
}
