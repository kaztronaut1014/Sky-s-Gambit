import 'package:flutter/material.dart';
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
            Container(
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
            const SizedBox(height: AppSpacing.md),

            // 3 Metric Summary Boxes
            Row(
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
                        MaterialPageRoute(
                          builder: (_) => const LeaderboardScreen(),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),

            // Accuracy by Topic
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
                    'Độ chính xác theo chủ đề',
                    style: AppTypography.titleCard(c.textPrimary),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _TopicAccuracyBar(
                    label: 'Mưa',
                    percent: 0.75,
                    color: c.topicRain,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _TopicAccuracyBar(
                    label: 'Nhiệt độ',
                    percent: 0.62,
                    color: c.topicTemp,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _TopicAccuracyBar(
                    label: 'PM2.5',
                    percent: 0.58,
                    color: c.topicAqi,
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.md),

            // Settings & Actions Group
            Container(
              decoration: BoxDecoration(
                color: c.bgSurface,
                borderRadius: AppSpacing.brLg,
                border: Border.all(color: c.borderDefault),
              ),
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
                        MaterialPageRoute(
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
                        MaterialPageRoute(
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
                        MaterialPageRoute(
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
    return InkWell(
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
    );
  }
}

class _TopicAccuracyBar extends StatelessWidget {
  final String label;
  final double percent;
  final Color color;

  const _TopicAccuracyBar({
    required this.label,
    required this.percent,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final pctInt = (percent * 100).round();

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTypography.body(c.textPrimary)),
            Text(
              '$pctInt%',
              style: AppTypography.labelBadge(color).copyWith(fontSize: 12),
            ),
          ],
        ),
        const SizedBox(height: 6),
        ClipRRect(
          borderRadius: BorderRadius.circular(999),
          child: LinearProgressIndicator(
            value: percent,
            minHeight: 8,
            backgroundColor: c.bgSurfaceAlt,
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ),
      ],
    );
  }
}
