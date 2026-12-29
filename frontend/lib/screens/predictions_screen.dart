import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/empty_state_box.dart';
import '../widgets/status_badge.dart';
import '../widgets/topic_tag.dart';
import 'settlement_result_screen.dart';

class PredictionsScreen extends StatefulWidget {
  final VoidCallback? onExploreMarkets;

  const PredictionsScreen({super.key, this.onExploreMarkets});

  @override
  State<PredictionsScreen> createState() => _PredictionsScreenState();
}

class _PredictionsScreenState extends State<PredictionsScreen> {
  int _tabIndex = 0; // 0: Đang chờ, 1: Thắng, 2: Thua, 3: VOID
  bool _previewEmptyState = false;

  static const _tabs = ['Đang chờ', 'Thắng', 'Thua', 'VOID'];

  List<PredictionItem> get _filteredItems {
    if (_previewEmptyState) return const [];
    return MockUiData.myPredictions.where((item) {
      switch (_tabIndex) {
        case 0:
          return item.status == MarketStatus.open ||
              item.status == MarketStatus.locked ||
              item.status == MarketStatus.resolving;
        case 1:
          return item.outcome == SettlementOutcome.win;
        case 2:
          return item.outcome == SettlementOutcome.lose;
        case 3:
          return item.status == MarketStatus.voided ||
              item.outcome == SettlementOutcome.voided;
        default:
          return true;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;
    final items = _filteredItems;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Dự đoán của tôi',
                  style: AppTypography.h1(c.textPrimary),
                ),
                TextButton.icon(
                  onPressed: () =>
                      setState(() => _previewEmptyState = !_previewEmptyState),
                  icon: Icon(
                    _previewEmptyState
                        ? Icons.visibility_rounded
                        : Icons.inbox_outlined,
                    size: 16,
                  ),
                  label: Text(
                    _previewEmptyState ? 'Hiện dữ liệu' : 'Test rỗng',
                    style: AppTypography.caption(c.brandPrimary)
                        .copyWith(fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // 4 filter tabs
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: Row(
                children: List.generate(_tabs.length, (i) {
                  final selected = _tabIndex == i;
                  final bg = selected ? c.brandPrimary : c.bgSurfaceAlt;
                  final fg = selected
                      ? (isDark ? const Color(0xFF061320) : Colors.white)
                      : c.textSecondary;

                  return Padding(
                    padding: const EdgeInsets.only(right: AppSpacing.sm),
                    child: BounceTap(
                      pressedScale: 0.92,
                      haptic: true,
                      child: AnimatedScale(
                        scale: selected ? 1.04 : 1.0,
                        duration: AppMotion.fast,
                        curve: AppMotion.bounce,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(999),
                          onTap: () => setState(() => _tabIndex = i),
                          child: AnimatedContainer(
                            duration: AppMotion.fast,
                            curve: AppMotion.snappy,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: selected ? c.brandPrimary : c.borderDefault,
                              ),
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: c.brandPrimary
                                            .withValues(alpha: 0.25),
                                        blurRadius: 8,
                                        offset: const Offset(0, 3),
                                      ),
                                    ]
                                  : const [],
                            ),
                            child: AnimatedDefaultTextStyle(
                              duration: AppMotion.fast,
                              style: AppTypography.labelBadge(fg)
                                  .copyWith(fontSize: 12),
                              child: Text(_tabs[i]),
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),

            if (items.isEmpty)
              EmptyStateBox(
                title: 'Bạn chưa có phiên nào ở mục "${_tabs[_tabIndex]}"',
                subtitle:
                    'Hãy nghiên cứu số liệu quan trắc 5 ngày gần nhất trước khi đưa ra dự đoán mới.',
                ctaLabel: 'Xem phiên mở hôm nay',
                onCtaTap: () {
                  if (_previewEmptyState) {
                    setState(() => _previewEmptyState = false);
                  } else {
                    widget.onExploreMarkets?.call();
                  }
                },
              )
            else
              ...List.generate(items.length, (index) {
                final item = items[index];
                return StaggeredEntrance(
                  key: ValueKey('pred-$_tabIndex-${item.id}'),
                  index: index,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: _PredictionCard(
                      item: item,
                      onTap: () {
                        Navigator.of(context).push(
                          AppPageRoute(
                            builder: (_) => SettlementResultScreen(
                              initialOutcome:
                                  item.outcome ?? SettlementOutcome.win,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _PredictionCard extends StatelessWidget {
  final PredictionItem item;
  final VoidCallback onTap;

  const _PredictionCard({
    required this.item,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    String statusHint;
    Color statusHintColor = c.brandPrimary;

    switch (item.status) {
      case MarketStatus.open:
        statusHint = 'Nhận nếu đúng: ${item.potentialPayout} điểm (chạm xem mẫu đối soát)';
        statusHintColor = c.brandPrimary;
      case MarketStatus.locked:
        statusHint = 'Đang chờ khung giờ đo kết thúc · Dự kiến nhận ${item.potentialPayout} đ';
        statusHintColor = c.statusWarn;
      case MarketStatus.resolving:
        statusHint = 'Đang đối soát số liệu trạm Open-Meteo...';
        statusHintColor = c.statusWarn;
      case MarketStatus.settled:
        if (item.outcome == SettlementOutcome.win) {
          statusHint = 'Thắng +${item.potentialPayout} điểm (lãi +${item.netProfit} đ) · Xem chi tiết →';
          statusHintColor = c.statusOpen;
        } else {
          statusHint = 'Không đạt ngưỡng thắng (-${item.pointsStaked} điểm) · Xem đối soát →';
          statusHintColor = c.statusError;
        }
      case MarketStatus.voided:
        statusHint = 'Đã hoàn +${item.pointsStaked} điểm do thiếu dữ liệu trạm đo →';
        statusHintColor = c.statusNeutral;
      case MarketStatus.draft:
        statusHint = 'Bản nháp';
    }

    return BounceTap(
      pressedScale: 0.98,
      child: Container(
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: AppSpacing.brLg,
          border: Border.all(color: c.borderDefault),
        ),
        child: InkWell(
          borderRadius: AppSpacing.brLg,
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TopicTag(topic: item.topic, regionLabel: item.region),
                    StatusBadge(status: item.status),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  item.questionSummary,
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Chọn: ${item.selectedOption} · Đặt ${item.pointsStaked} đ · Odds ${item.lockedOdds.toStringAsFixed(1)}×',
                  style: AppTypography.caption(c.textSecondary),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  statusHint,
                  style: AppTypography.labelBadge(statusHintColor)
                      .copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
