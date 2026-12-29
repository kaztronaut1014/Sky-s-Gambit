import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import '../widgets/research_bar_chart.dart';
import '../widgets/status_badge.dart';
import '../widgets/topic_tag.dart';
import 'widgets/confirm_prediction_sheet.dart';

class MarketDetailScreen extends StatefulWidget {
  final MarketItem? market;

  const MarketDetailScreen({
    super.key,
    this.market,
  });

  @override
  State<MarketDetailScreen> createState() => _MarketDetailScreenState();
}

extension _ResolveMarket on MarketDetailScreen {
  MarketItem get resolvedMarket => market ?? MockUiData.markets.first;
}

class _MarketDetailScreenState extends State<MarketDetailScreen> {
  final TextEditingController _noteCtrl = TextEditingController();
  int _selectedOption = 0;

  @override
  void dispose() {
    _noteCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final m = widget.resolvedMarket;
    final isOpen = m.status == MarketStatus.open;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Chi tiết phiên dự đoán'),
        actions: [
          IconButton(
            tooltip: 'Chia sẻ liên kết công khai',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Đã sao chép liên kết xem công khai (Public Market P2)',
                  ),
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
          // Tags row
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.xs,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              TopicTag(topic: m.topic, regionLabel: m.regionFull.split(',').first),
              StatusBadge(status: m.status, showVietnameseLabel: true),
              Text(
                m.countdownOrTime,
                style: AppTypography.caption(
                  isOpen ? c.statusWarn : c.textSecondary,
                ).copyWith(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),

          // Full question
          Text(
            m.question,
            style: AppTypography.h2(c.textPrimary),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Research Bar Chart (5 days + threshold line)
          StaggeredEntrance(
            index: 0,
            child: ResearchBarChart(
              points: m.recentBars,
              threshold: m.thresholdValue,
              unit: m.thresholdUnit,
              title: 'Hồ sơ nghiên cứu · 5 ngày gần nhất (${m.thresholdUnit})',
              sourceNote: 'Nguồn: ${m.dataSource}',
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Research brief text card
          StaggeredEntrance(
            index: 1,
            child: Container(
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
                    'Quy tắc đối soát (PRD)',
                    style: AppTypography.titleCard(c.textPrimary),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _RuleBullet(label: 'Trạm / Khu vực', value: m.regionFull),
                  _RuleBullet(label: 'Khung giờ đo', value: m.timeframe),
                  _RuleBullet(
                    label: 'Ngưỡng thắng',
                    value:
                        '> ${m.thresholdValue.toStringAsFixed(1).replaceAll('.', ',')} ${m.thresholdUnit} (tích lũy / đỉnh đo)',
                  ),
                  _RuleBullet(label: 'Nguồn chốt số liệu', value: m.dataSource),
                  const _RuleBullet(
                    label: 'Chính sách hủy',
                    value: 'VOID hoàn 100% điểm nếu trạm mất tín hiệu đo',
                  ),
                  const Divider(height: AppSpacing.xl),
                  Text(
                    'Nhận định khí tượng ngắn',
                    style: AppTypography.bodyStrong(c.textPrimary),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    m.researchNote,
                    style: AppTypography.body(c.textSecondary),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.md),

          // Optional Personal Note
          StaggeredEntrance(
            index: 2,
            child: Container(
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: c.bgSurface,
                borderRadius: AppSpacing.brLg,
                border: Border.all(color: c.borderDefault),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppTextField(
                    label: 'Ghi chú cá nhân (tùy chọn)',
                    hintText:
                        'Ví dụ: Mây đối lưu dâng nhanh từ hướng Tây Nam lúc 13:00...',
                    controller: _noteCtrl,
                    maxLines: 2,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Lưu lại lý do để tự đối chiếu khi có kết quả đối soát.',
                    style: AppTypography.caption(c.textSecondary),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
        ],
      ),

      // Bottom sticky prediction selector
      bottomNavigationBar: Container(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.md,
          AppSpacing.lg,
          AppSpacing.lg,
        ),
        decoration: BoxDecoration(
          color: c.bgSurface,
          border: Border(top: BorderSide(color: c.borderDefault)),
        ),
        child: SafeArea(
          top: false,
          child: isOpen
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chọn phương án (mở bảng xác nhận điểm)',
                      style: AppTypography.caption(c.textSecondary),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Row(
                      children: [
                        Expanded(
                          child: _BottomOddsChoice(
                            label: m.optionALabel,
                            odds: m.optionAOdds,
                            selected: _selectedOption == 0,
                            onTap: () {
                              setState(() => _selectedOption = 0);
                              ConfirmPredictionSheet.show(
                                context,
                                market: m,
                                initialOptionIndex: 0,
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: _BottomOddsChoice(
                            label: m.optionBLabel,
                            odds: m.optionBOdds,
                            selected: _selectedOption == 1,
                            onTap: () {
                              setState(() => _selectedOption = 1);
                              ConfirmPredictionSheet.show(
                                context,
                                market: m,
                                initialOptionIndex: 1,
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                )
              : const PrimaryButton(
                  label: 'Phiên đã khóa nhận cược',
                  isDisabled: true,
                ),
        ),
      ),
    );
  }
}

class _RuleBullet extends StatelessWidget {
  final String label;
  final String value;

  const _RuleBullet({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('• ', style: AppTypography.body(c.textSecondary)),
          Expanded(
            child: RichText(
              text: TextSpan(
                style: AppTypography.body(c.textSecondary),
                children: [
                  TextSpan(
                    text: '$label: ',
                    style: AppTypography.bodyStrong(c.textPrimary),
                  ),
                  TextSpan(text: value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _BottomOddsChoice extends StatelessWidget {
  final String label;
  final double odds;
  final bool selected;
  final VoidCallback onTap;

  const _BottomOddsChoice({
    required this.label,
    required this.odds,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return BounceTap(
      pressedScale: 0.94,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brMd,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          curve: AppMotion.snappy,
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          decoration: BoxDecoration(
            color: selected ? c.brandSoft : c.bgSurfaceAlt,
            borderRadius: AppSpacing.brMd,
            border: Border.all(
              color: selected ? c.brandPrimary : c.borderDefault,
              width: 1.5,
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
                    selected ? c.brandPrimary : c.textPrimary,
                  ),
                ),
              ),
              Text(
                '${odds.toStringAsFixed(1)}×',
                style: AppTypography.numericOdds(
                  selected ? c.brandPrimary : c.textPrimary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
