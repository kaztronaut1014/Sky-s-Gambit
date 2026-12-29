import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/coin_badge.dart';
import '../widgets/empty_state_box.dart';
import '../widgets/market_card.dart';
import '../widgets/topic_filter_bar.dart';
import 'market_detail_screen.dart';
import 'notifications_screen.dart';
import 'onboarding_region_screen.dart';
import 'widgets/confirm_prediction_sheet.dart';

class HomeScreen extends StatefulWidget {
  final VoidCallback? onOpenWalletTab;

  const HomeScreen({super.key, this.onOpenWalletTab});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  MarketTopic? _selectedTopic;
  String _selectedRegion = MockUiData.currentRegion;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final filteredMarkets = _selectedTopic == null
        ? MockUiData.markets
        : MockUiData.markets.where((m) => m.topic == _selectedTopic).toList();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            // Top Header: Region picker + CoinBadge + Notification bell
            Row(
              children: [
                Icon(
                  Icons.location_on_outlined,
                  color: c.brandPrimary,
                  size: 22,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: BounceTap(
                    pressedScale: 0.97,
                    child: InkWell(
                      borderRadius: AppSpacing.brSm,
                      onTap: () async {
                        final result = await Navigator.of(context).push<String>(
                          AppPageRoute(
                            builder: (_) =>
                                const OnboardingRegionScreen(isFromHome: true),
                          ),
                        );
                        if (result != null && mounted) {
                          setState(() => _selectedRegion = result);
                        }
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Khu vực theo dõi',
                            style: AppTypography.caption(c.textSecondary),
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  _selectedRegion,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTypography.titleCard(c.textPrimary),
                                ),
                              ),
                              Icon(
                                Icons.arrow_drop_down_rounded,
                                color: c.textPrimary,
                                size: 20,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                CoinBadge(
                  points: MockUiData.currentBalance,
                  onTap: widget.onOpenWalletTab,
                ),
                const SizedBox(width: AppSpacing.sm),
                BounceTap(
                  pressedScale: 0.9,
                  haptic: true,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      IconButton(
                        onPressed: () {
                          Navigator.of(context).push(
                            AppPageRoute(
                              builder: (_) => const NotificationsScreen(),
                            ),
                          );
                        },
                        icon: Icon(
                          Icons.notifications_none_rounded,
                          color: c.textPrimary,
                          size: 24,
                        ),
                      ),
                      Positioned(
                        right: 9,
                        top: 9,
                        child: PulseDot(
                          color: c.statusError,
                          size: 7,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Info Banner: Phiên mới mở lúc 06:00 mỗi ngày
            StaggeredEntrance(
              index: 0,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.md),
                decoration: BoxDecoration(
                  color: c.brandSoft,
                  borderRadius: AppSpacing.brMd,
                  border: Border.all(
                    color: c.brandPrimary.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(
                      Icons.access_time_rounded,
                      color: c.brandPrimary,
                      size: 20,
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Phiên mới mở lúc 06:00 mỗi ngày',
                            style: AppTypography.labelBadge(c.brandPrimary)
                                .copyWith(fontSize: 12),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            '3 phiên TP.HCM đang mở · Đọc dữ liệu trước khi chọn',
                            style: AppTypography.caption(c.textSecondary),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Topic filter chips
            TopicFilterBar(
              selectedTopic: _selectedTopic,
              onSelected: (topic) => setState(() => _selectedTopic = topic),
            ),
            const SizedBox(height: AppSpacing.lg),

            // Section heading
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Đang mở nhận dự đoán',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                AnimatedSwitcher(
                  duration: AppMotion.fast,
                  child: Text(
                    '${filteredMarkets.length} phiên',
                    key: ValueKey(filteredMarkets.length),
                    style: AppTypography.caption(c.textSecondary),
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Market list
            if (filteredMarkets.isEmpty)
              EmptyStateBox(
                title: 'Chưa có phiên nào ở chủ đề này',
                subtitle: 'Hãy thử chọn chủ đề khác hoặc quay lại lúc 06:00.',
                ctaLabel: 'Xem tất cả phiên',
                onCtaTap: () => setState(() => _selectedTopic = null),
              )
            else
              ...List.generate(filteredMarkets.length, (index) {
                final market = filteredMarkets[index];
                return StaggeredEntrance(
                  key: ValueKey('${_selectedTopic?.name ?? 'all'}-${market.id}'),
                  index: index,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: MarketCard(
                      market: market,
                      selectedOptionIndex: 0,
                      onCardTap: () {
                        Navigator.of(context).push(
                          AppPageRoute(
                            builder: (_) => MarketDetailScreen(market: market),
                          ),
                        );
                      },
                      onOptionTap: (optionIndex) {
                        if (market.status == MarketStatus.open) {
                          ConfirmPredictionSheet.show(
                            context,
                            market: market,
                            initialOptionIndex: optionIndex,
                          );
                        }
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
