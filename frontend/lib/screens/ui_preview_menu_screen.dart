import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/status_badge.dart';
import 'admin_mini_screen.dart';
import 'auth_screen.dart';
import 'leaderboard_screen.dart';
import 'main_shell_screen.dart';
import 'market_detail_screen.dart';
import 'notifications_screen.dart';
import 'onboarding_region_screen.dart';
import 'settlement_result_screen.dart';
import 'widgets/confirm_prediction_sheet.dart';

class UiPreviewMenuScreen extends StatelessWidget {
  final ValueNotifier<ThemeMode> themeNotifier;

  const UiPreviewMenuScreen({
    super.key,
    required this.themeNotifier,
  });

  void _toggleTheme(BuildContext context) {
    final isDark = context.isDarkMode;
    themeNotifier.value = isDark ? ThemeMode.light : ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    final items = <_PreviewRouteItem>[
      _PreviewRouteItem(
        number: '00',
        group: 'SHELL',
        title: 'Main Shell (4 Tab chính + BottomNavBar)',
        subtitle: 'Trang chủ · Dự đoán · Ví điểm · Hồ sơ',
        icon: Icons.dashboard_customize_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => MainShellScreen(themeNotifier: themeNotifier),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '01',
        group: 'FE 1',
        title: 'Trang chủ (Home)',
        subtitle: 'Chọn khu vực, lọc Mưa / Nhiệt độ / PM2.5, danh sách phiên',
        icon: Icons.home_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => MainShellScreen(
              initialIndex: 0,
              themeNotifier: themeNotifier,
            ),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '02',
        group: 'FE 1',
        title: 'Chi tiết phiên + Biểu đồ 5 ngày',
        subtitle: 'Quy tắc đối soát PRD, ghi chú cá nhân & chọn tỷ lệ',
        icon: Icons.analytics_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => MarketDetailScreen(
              market: MockUiData.markets.first,
            ),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '02b',
        group: 'FE 1',
        title: 'BottomSheet Xác nhận đặt điểm',
        subtitle: 'Mở trực tiếp ConfirmPredictionSheet (50/100/250/Tối đa)',
        icon: Icons.touch_app_outlined,
        onOpen: (ctx) => ConfirmPredictionSheet.show(
          ctx,
          market: MockUiData.markets.first,
          initialOptionIndex: 0,
        ),
      ),
      _PreviewRouteItem(
        number: '03',
        group: 'FE 1',
        title: 'Dự đoán của tôi',
        subtitle: '4 tab trạng thái (Đang chờ / Thắng / Thua / VOID) + Empty state',
        icon: Icons.receipt_long_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => MainShellScreen(
              initialIndex: 1,
              themeNotifier: themeNotifier,
            ),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '04',
        group: 'FE 1',
        title: 'Kết quả đối soát (Thắng / Thua / VOID)',
        subtitle: 'Thực đo vs Ngưỡng thắng, giải thích hiện tượng & ghi chú cũ',
        icon: Icons.verified_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => const SettlementResultScreen(),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '05',
        group: 'FE 1',
        title: 'Thông báo',
        subtitle: 'Mở phiên 06:00, nhắc khóa 15p, kết quả SETTLED & hoàn VOID',
        icon: Icons.notifications_none_rounded,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => const NotificationsScreen(),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '06',
        group: 'FE 1',
        title: 'Ví điểm ảo & PointLedger',
        subtitle: 'Số dư khả dụng, thưởng quảng cáo +50đ, lịch sử sổ cái',
        icon: Icons.account_balance_wallet_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => MainShellScreen(
              initialIndex: 2,
              themeNotifier: themeNotifier,
            ),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '07',
        group: 'FE 2',
        title: 'Đăng nhập / Đăng ký',
        subtitle: 'Segmented form + cam kết Free-to-Play tặng 1.000 điểm',
        icon: Icons.login_rounded,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => AuthScreen(themeNotifier: themeNotifier),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '08',
        group: 'FE 2',
        title: 'Chọn khu vực quan tâm (Onboarding)',
        subtitle: 'Không cần GPS · Quận 1, Thủ Đức, Tân Bình, Bình Thạnh, Q7',
        icon: Icons.location_city_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => OnboardingRegionScreen(themeNotifier: themeNotifier),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '09',
        group: 'FE 2',
        title: 'Hồ sơ & Thống kê',
        subtitle: 'Độ chính xác theo chủ đề + công tắc Sáng/Tối',
        icon: Icons.person_outline_rounded,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => MainShellScreen(
              initialIndex: 3,
              themeNotifier: themeNotifier,
            ),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '10',
        group: 'FE 2',
        title: 'Bảng xếp hạng (Podium Top 1–2–3)',
        subtitle: 'Xếp hạng Tuần / Mùa theo % dự đoán chính xác',
        icon: Icons.emoji_events_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => const LeaderboardScreen(),
          ),
        ),
      ),
      _PreviewRouteItem(
        number: '11',
        group: 'FE 2',
        title: 'Admin Mini (Demo)',
        subtitle: 'Tạo phiên nhanh, khóa/chốt/VOID & đồng bộ Open-Meteo',
        icon: Icons.admin_panel_settings_outlined,
        onOpen: (ctx) => Navigator.push(
          ctx,
          AppPageRoute(
            builder: (_) => const AdminMiniScreen(),
          ),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Sky's Gambit · UI Preview"),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: BounceTap(
              pressedScale: 0.93,
              haptic: true,
              child: TextButton.icon(
                onPressed: () => _toggleTheme(context),
                style: TextButton.styleFrom(
                  backgroundColor: c.brandSoft,
                  foregroundColor: c.brandPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
                icon: AnimatedSwitcher(
                  duration: AppMotion.normal,
                  transitionBuilder: (child, anim) => RotationTransition(
                    turns: Tween<double>(begin: 0.75, end: 1.0).animate(anim),
                    child: FadeTransition(opacity: anim, child: child),
                  ),
                  child: Icon(
                    isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                    key: ValueKey(isDark),
                    size: 18,
                  ),
                ),
                label: Text(
                  isDark ? 'Sang Light' : 'Sang Dark',
                  style: AppTypography.labelBadge(c.brandPrimary)
                      .copyWith(fontSize: 12),
                ),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Design system quick showcase card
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
                  'Design System Starter v1.0 · TP.HCM',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                const SizedBox(height: 4),
                Text(
                  'Font Be Vietnam Pro · 14 Token màu Light/Dark · Chạm bất kỳ mục nào bên dưới để kiểm tra từng màn hình.',
                  style: AppTypography.caption(c.textSecondary),
                ),
                const SizedBox(height: AppSpacing.md),
                const Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    StatusBadge(status: MarketStatus.open),
                    StatusBadge(status: MarketStatus.locked),
                    StatusBadge(status: MarketStatus.resolving),
                    StatusBadge(status: MarketStatus.settled),
                    StatusBadge(status: MarketStatus.voided),
                    StatusBadge(status: MarketStatus.draft),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          ...List.generate(items.length, (index) {
            final item = items[index];
            return StaggeredEntrance(
              index: index,
              offset: const Offset(0, 14),
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                child: BounceTap(
                  pressedScale: 0.975,
                  child: Material(
                    color: c.bgSurface,
                    shape: RoundedRectangleBorder(
                      borderRadius: AppSpacing.brLg,
                      side: BorderSide(color: c.borderDefault),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: ListTile(
                      shape: RoundedRectangleBorder(
                        borderRadius: AppSpacing.brLg,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: 6,
                      ),
                      leading: Container(
                        width: 42,
                        height: 42,
                        decoration: BoxDecoration(
                          color: c.brandSoft,
                          borderRadius: AppSpacing.brMd,
                        ),
                        child: Icon(item.icon, color: c.brandPrimary, size: 22),
                      ),
                      title: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 6,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: c.bgSurfaceAlt,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: Text(
                              '${item.number} · ${item.group}',
                              style: AppTypography.labelBadge(c.textSecondary)
                                  .copyWith(fontSize: 10),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item.title,
                              style: AppTypography.bodyStrong(c.textPrimary),
                            ),
                          ),
                        ],
                      ),
                      subtitle: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          item.subtitle,
                          style: AppTypography.caption(c.textSecondary),
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: c.textSecondary,
                      ),
                      onTap: () => item.onOpen(context),
                    ),
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _PreviewRouteItem {
  final String number;
  final String group;
  final String title;
  final String subtitle;
  final IconData icon;
  final void Function(BuildContext context) onOpen;

  const _PreviewRouteItem({
    required this.number,
    required this.group,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onOpen,
  });
}
