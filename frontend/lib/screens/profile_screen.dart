import 'dart:async';
import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import 'admin_mini_screen.dart';
import 'auth_screen.dart';
import 'leaderboard_screen.dart';

class ProfileScreen extends StatefulWidget {
  final ValueNotifier<ThemeMode>? themeNotifier;

  const ProfileScreen({super.key, this.themeNotifier});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool _lockReminderEnabled = true;

  void _toggleTheme() {
    final notifier = widget.themeNotifier;
    if (notifier == null) return;
    final currentlyDark = context.isDarkMode;
    notifier.value = currentlyDark ? ThemeMode.light : ThemeMode.dark;
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            Text(
              'Hồ sơ & Thống kê',
              style: AppTypography.h1(c.textPrimary),
            ),
            const SizedBox(height: AppSpacing.lg),

            // User Header Card
            StaggeredEntrance(
              index: 0,
              child: Container(
                padding: const EdgeInsets.all(AppSpacing.lg),
                decoration: BoxDecoration(
                  color: c.bgSurface,
                  borderRadius: AppSpacing.brLg,
                  border: Border.all(color: c.borderDefault),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 26,
                      backgroundColor: c.brandSoft,
                      child: Text(
                        'MT',
                        style: AppTypography.h2(c.brandPrimary),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            MockUiData.currentUserName,
                            style: AppTypography.titleCard(c.textPrimary),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Khu vực: ${MockUiData.currentRegion}',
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

            // 3 Metric Summary Boxes
            StaggeredEntrance(
              index: 1,
              child: Row(
                children: [
                  const Expanded(
                    child: _StatMetricCard(
                      value: '68%',
                      label: 'Độ chính xác',
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  const Expanded(
                    child: _StatMetricCard(
                      value: '22',
                      label: 'Số phiên',
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: _StatMetricCard(
                      value: '#14',
                      label: 'Hạng tuần',
                      onTap: () {
                        Navigator.of(context).push(
                          AppPageRoute(
                            builder: (_) => const LeaderboardScreen(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Accuracy by Topic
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
                    Text(
                      'Độ chính xác theo chủ đề',
                      style: AppTypography.titleCard(c.textPrimary),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _TopicAccuracyBar(
                      label: 'Mưa',
                      percent: 0.75,
                      color: c.topicRain,
                      delayMs: 120,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _TopicAccuracyBar(
                      label: 'Nhiệt độ',
                      percent: 0.62,
                      color: c.topicTemp,
                      delayMs: 240,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    _TopicAccuracyBar(
                      label: 'PM2.5',
                      percent: 0.58,
                      color: c.topicAqi,
                      delayMs: 360,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Settings & Actions Group
            Material(
              color: c.bgSurface,
              shape: RoundedRectangleBorder(
                borderRadius: AppSpacing.brLg,
                side: BorderSide(color: c.borderDefault),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  ListTile(
                    leading: Icon(
                      isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
                      color: c.brandPrimary,
                    ),
                    title: Text(
                      'Giao diện Sáng / Tối',
                      style: AppTypography.bodyStrong(c.textPrimary),
                    ),
                    subtitle: Text(
                      isDark ? 'Đang bật chế độ Tối' : 'Đang bật chế độ Sáng',
                      style: AppTypography.caption(c.textSecondary),
                    ),
                    trailing: Switch(
                      value: isDark,
                      activeThumbColor: c.brandPrimary,
                      onChanged:
                          widget.themeNotifier != null ? (_) => _toggleTheme() : null,
                    ),
                    onTap: widget.themeNotifier != null ? _toggleTheme : null,
                  ),
                  Divider(height: 1, color: c.borderDefault),
                  ListTile(
                    leading: Icon(
                      Icons.emoji_events_outlined,
                      color: c.accentGold,
                    ),
                    title: Text(
                      'Bảng xếp hạng',
                      style: AppTypography.bodyStrong(c.textPrimary),
                    ),
                    trailing: Icon(
                      Icons.chevron_right_rounded,
                      color: c.textSecondary,
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        AppPageRoute(
                          builder: (_) => const LeaderboardScreen(),
                        ),
                      );
                    },
                  ),
                  Divider(height: 1, color: c.borderDefault),
                  ListTile(
                    leading: Icon(
                      Icons.notifications_active_outlined,
                      color: c.textSecondary,
                    ),
                    title: Text(
                      'Nhắc trước giờ khóa phiên (15p)',
                      style: AppTypography.bodyStrong(c.textPrimary),
                    ),
                    trailing: Switch(
                      value: _lockReminderEnabled,
                      activeThumbColor: c.brandPrimary,
                      onChanged: (v) =>
                          setState(() => _lockReminderEnabled = v),
                    ),
                  ),
                  Divider(height: 1, color: c.borderDefault),
                  ListTile(
                    leading: Icon(
                      Icons.admin_panel_settings_outlined,
                      color: c.brandPrimary,
                    ),
                    title: Text(
                      'Admin Mini Panel (chỉ role=admin)',
                      style: AppTypography.bodyStrong(c.textPrimary),
                    ),
                    trailing: Text(
                      'Mở →',
                      style: AppTypography.labelBadge(c.brandPrimary)
                          .copyWith(fontSize: 12),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        AppPageRoute(
                          builder: (_) => const AdminMiniScreen(),
                        ),
                      );
                    },
                  ),
                  Divider(height: 1, color: c.borderDefault),
                  ListTile(
                    leading: Icon(
                      Icons.logout_rounded,
                      color: c.statusError,
                    ),
                    title: Text(
                      'Đăng xuất',
                      style: AppTypography.bodyStrong(c.statusError),
                    ),
                    onTap: () {
                      Navigator.of(context).push(
                        AppPageRoute(
                          builder: (_) => AuthScreen(
                            themeNotifier: widget.themeNotifier,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatMetricCard extends StatelessWidget {
  final String value;
  final String label;
  final VoidCallback? onTap;

  const _StatMetricCard({
    required this.value,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return BounceTap(
      enabled: onTap != null,
      pressedScale: 0.94,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brLg,
        child: Container(
          padding: const EdgeInsets.symmetric(
            vertical: AppSpacing.lg,
            horizontal: AppSpacing.sm,
          ),
          decoration: BoxDecoration(
            color: c.bgSurface,
            borderRadius: AppSpacing.brLg,
            border: Border.all(color: c.borderDefault),
          ),
          child: Column(
            children: [
              Text(
                value,
                style: AppTypography.h1(c.brandPrimary),
              ),
              const SizedBox(height: 4),
              Text(
                label,
                textAlign: TextAlign.center,
                style: AppTypography.caption(c.textSecondary),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopicAccuracyBar extends StatefulWidget {
  final String label;
  final double percent;
  final Color color;
  final int delayMs;

  const _TopicAccuracyBar({
    required this.label,
    required this.percent,
    required this.color,
    this.delayMs = 0,
  });

  @override
  State<_TopicAccuracyBar> createState() => _TopicAccuracyBarState();
}

class _TopicAccuracyBarState extends State<_TopicAccuracyBar> {
  double _target = 0;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _delayTimer = Timer(Duration(milliseconds: widget.delayMs), () {
      if (mounted) {
        setState(() => _target = widget.percent);
      }
    });
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: _target),
      duration: AppMotion.slow,
      curve: AppMotion.snappy,
      builder: (context, animatedValue, _) {
        final pctInt = (animatedValue * 100).round();
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(widget.label, style: AppTypography.body(c.textPrimary)),
                Text(
                  '$pctInt%',
                  style: AppTypography.labelBadge(widget.color)
                      .copyWith(fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 6),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: animatedValue,
                minHeight: 8,
                backgroundColor: c.bgSurfaceAlt,
                valueColor: AlwaysStoppedAnimation<Color>(widget.color),
              ),
            ),
          ],
        );
      },
    );
  }
}
