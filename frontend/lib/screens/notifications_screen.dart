import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late List<NotificationItem> _items;

  @override
  void initState() {
    super.initState();
    _items = List.of(MockUiData.notifications);
  }

  void _markAllRead() {
    setState(() {
      _items = _items
          .map(
            (n) => NotificationItem(
              id: n.id,
              title: n.title,
              body: n.body,
              timeLabel: n.timeLabel,
              badgeType: n.badgeType,
              unread: false,
            ),
          )
          .toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Thông báo'),
        actions: [
          TextButton(
            onPressed: _markAllRead,
            child: Text(
              'Đọc hết',
              style: AppTypography.bodyStrong(c.brandPrimary)
                  .copyWith(fontSize: 13),
            ),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: _items.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.sm),
        itemBuilder: (context, index) {
          final item = _items[index];
          final (iconData, accentColor) = _visualForStatus(c, item.badgeType);

          return StaggeredEntrance(
            key: ValueKey(item.id),
            index: index,
            offset: const Offset(0, 16),
            child: AnimatedContainer(
              duration: AppMotion.normal,
              curve: AppMotion.snappy,
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: BoxDecoration(
                color: item.unread
                    ? c.brandSoft.withValues(alpha: 0.55)
                    : c.bgSurface,
                borderRadius: AppSpacing.brLg,
                border: Border.all(
                  color: item.unread
                      ? c.brandPrimary.withValues(alpha: 0.4)
                      : c.borderDefault,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: accentColor.withValues(alpha: 0.14),
                      borderRadius: AppSpacing.brMd,
                    ),
                    child: Icon(iconData, color: accentColor, size: 20),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                item.title,
                                style: AppTypography.bodyStrong(c.textPrimary),
                              ),
                            ),
                            Text(
                              item.timeLabel,
                              style: AppTypography.caption(c.textSecondary),
                            ),
                            AnimatedSwitcher(
                              duration: AppMotion.fast,
                              transitionBuilder: (child, anim) =>
                                  ScaleTransition(scale: anim, child: child),
                              child: item.unread
                                  ? Padding(
                                      key: const ValueKey('unread-dot'),
                                      padding: const EdgeInsets.only(left: 6),
                                      child: PulseDot(
                                        color: c.brandPrimary,
                                        size: 7,
                                      ),
                                    )
                                  : const SizedBox.shrink(
                                      key: ValueKey('read-dot'),
                                    ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          item.body,
                          style: AppTypography.body(c.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  (IconData, Color) _visualForStatus(AppColors c, MarketStatus status) {
    switch (status) {
      case MarketStatus.open:
        return (Icons.wb_sunny_outlined, c.brandPrimary);
      case MarketStatus.locked:
        return (Icons.timer_outlined, c.statusWarn);
      case MarketStatus.settled:
        return (Icons.emoji_events_outlined, c.statusOpen);
      case MarketStatus.resolving:
        return (Icons.sync_problem_rounded, c.statusWarn);
      case MarketStatus.voided:
      case MarketStatus.draft:
        return (Icons.restore_rounded, c.statusNeutral);
    }
  }
}
