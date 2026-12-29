import 'package:flutter/material.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/primary_button.dart';

class SettlementResultScreen extends StatefulWidget {
  final SettlementOutcome initialOutcome;

  const SettlementResultScreen({
    super.key,
    this.initialOutcome = SettlementOutcome.win,
  });

  @override
  State<SettlementResultScreen> createState() => _SettlementResultScreenState();
}

class _SettlementResultScreenState extends State<SettlementResultScreen> {
  late SettlementOutcome _outcome;

  @override
  void initState() {
    super.initState();
    _outcome = widget.initialOutcome;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    late final Color bannerAccent;
    late final Color bannerBg;
    late final IconData bannerIcon;
    late final String badgeText;
    late final String mainPointsText;
    late final String subPointsText;
    late final String measuredValue;

    switch (_outcome) {
      case SettlementOutcome.win:
        bannerAccent = c.statusOpen;
        bannerBg = isDark ? const Color(0xFF102E24) : const Color(0xFFECFDF5);
        bannerIcon = Icons.check_circle_rounded;
        badgeText = 'DỰ ĐOÁN CHÍNH XÁC · SETTLED';
        mainPointsText = '+180 điểm';
        subPointsText = 'Đặt 100 điểm · Có mưa · Tỷ lệ khóa 1.8× (lãi +80)';
        measuredValue = '2,4 mm';
      case SettlementOutcome.lose:
        bannerAccent = c.statusError;
        bannerBg = isDark ? const Color(0xFF33181E) : const Color(0xFFFEF2F2);
        bannerIcon = Icons.cancel_rounded;
        badgeText = 'CHƯA CHÍNH XÁC · SETTLED';
        mainPointsText = '-100 điểm';
        subPointsText = 'Đặt 100 điểm · Có mưa · Lượng mưa chưa vượt ngưỡng';
        measuredValue = '0,4 mm';
      case SettlementOutcome.voided:
        bannerAccent = c.statusNeutral;
        bannerBg = isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9);
        bannerIcon = Icons.restore_rounded;
        badgeText = 'PHIÊN HỦY · VOID HOÀN ĐIỂM';
        mainPointsText = '+100 điểm';
        subPointsText = 'Hoàn 100% điểm gốc do trạm đo gián đoạn dữ liệu';
        measuredValue = 'N/A (Mất mẫu)';
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kết quả đối soát'),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Đã sao chép thẻ kết quả đối soát'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            icon: const Icon(Icons.share_outlined, size: 20),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Quick state switcher for UI demo (Thắng / Thua / VOID)
          Row(
            children: [
              Text(
                'Trạng thái mẫu:',
                style: AppTypography.caption(c.textSecondary),
              ),
              const SizedBox(width: AppSpacing.sm),
              ...[
                ('Thắng', SettlementOutcome.win),
                ('Thua', SettlementOutcome.lose),
                ('VOID', SettlementOutcome.voided),
              ].map((e) {
                final selected = _outcome == e.$2;
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(e.$1),
                    selected: selected,
                    onSelected: (_) => setState(() => _outcome = e.$2),
                    labelStyle: AppTypography.labelBadge(
                      selected ? c.brandPrimary : c.textSecondary,
                    ),
                    selectedColor: c.brandSoft,
                    backgroundColor: c.bgSurfaceAlt,
                    side: BorderSide(
                      color: selected ? c.brandPrimary : c.borderDefault,
                    ),
                    visualDensity: VisualDensity.compact,
                  ),
                );
              }),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Hero Result Card
          Container(
            padding: const EdgeInsets.all(AppSpacing.xl),
            decoration: BoxDecoration(
              color: bannerBg,
              borderRadius: AppSpacing.brLg,
              border: Border.all(
                color: bannerAccent.withValues(alpha: 0.55),
                width: 1.4,
              ),
            ),
            child: Column(
              children: [
                Icon(bannerIcon, color: bannerAccent, size: 42),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  badgeText,
                  style: AppTypography.labelBadge(bannerAccent),
                ),
                const SizedBox(height: 6),
                Text(
                  mainPointsText,
                  style: AppTypography.displayBalance(bannerAccent),
                ),
                const SizedBox(height: 6),
                Text(
                  subPointsText,
                  textAlign: TextAlign.center,
                  style: AppTypography.caption(c.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Actual Measured Observation Card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: c.bgSurface,
              borderRadius: AppSpacing.brLg,
              border: Border.all(color: c.borderDefault),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Số liệu quan trắc thực tế',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: c.brandSoft,
                          borderRadius: AppSpacing.brMd,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'THỰC ĐO',
                              style: AppTypography.labelBadge(c.brandPrimary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              measuredValue,
                              style: AppTypography.h2(c.brandPrimary),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: c.bgSurfaceAlt,
                          borderRadius: AppSpacing.brMd,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'NGƯỠNG THẮNG',
                              style: AppTypography.labelBadge(c.textSecondary),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              '> 1,0 mm',
                              style: AppTypography.h2(c.textPrimary),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  _outcome == SettlementOutcome.voided
                      ? 'Phép tính: Thiếu 2/4 bản ghi giờ 16:00–18:00 do API trạm bảo trì → Kích hoạt hoàn điểm tự động.'
                      : 'Phép tính: Tổng tích lũy theo giờ 14:00–18:00 (0,2 + 1,1 + 0,8 + 0,3 = 2,4 mm)',
                  style: AppTypography.caption(c.textSecondary),
                ),
                const SizedBox(height: 6),
                Text(
                  'Nguồn: Open-Meteo Observation · Trạm Quận 1 · Chốt lúc 18:15 GMT+7',
                  style: AppTypography.caption(c.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Phenomenon Explanation Card
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: c.bgSurface,
              borderRadius: AppSpacing.brLg,
              border: Border.all(color: c.borderDefault),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Giải thích hiện tượng',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Đối lưu ẩm phát triển mạnh vào khung 15:00–17:00 sau khi nền nhiệt buổi trưa đạt 33°C, gây mưa rào cục bộ tại khu vực trung tâm TP.HCM.',
                  style: AppTypography.body(c.textSecondary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // User's saved note
          Container(
            padding: const EdgeInsets.all(AppSpacing.lg),
            decoration: BoxDecoration(
              color: c.bgSurfaceAlt,
              borderRadius: AppSpacing.brLg,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Ghi chú của bạn lúc đặt cược',
                  style: AppTypography.caption(c.textSecondary),
                ),
                const SizedBox(height: 4),
                Text(
                  '“Mây đối lưu dâng nhanh từ hướng Tây Nam lúc 13:00, độ ẩm cao.”',
                  style: AppTypography.bodyStrong(c.textPrimary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          PrimaryButton(
            label: 'Quay lại phiên hôm nay',
            onPressed: () => Navigator.of(context).maybePop(),
          ),
        ],
      ),
    );
  }
}
