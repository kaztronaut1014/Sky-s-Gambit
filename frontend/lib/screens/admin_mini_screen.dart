import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../models/ui_models.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/primary_button.dart';
import '../widgets/status_badge.dart';

class AdminMiniScreen extends StatefulWidget {
  const AdminMiniScreen({super.key});

  @override
  State<AdminMiniScreen> createState() => _AdminMiniScreenState();
}

class _AdminMiniScreenState extends State<AdminMiniScreen> {
  MarketTopic _newTopic = MarketTopic.rain;
  String _newStation = 'Quận 1 (Trạm Q1)';
  bool _isSyncing = false;

  final List<_AdminSessionRow> _sessions = [
    _AdminSessionRow(
      title: 'Mưa Quận 1 (14–18h) · > 1,0 mm',
      status: MarketStatus.open,
    ),
    _AdminSessionRow(
      title: 'PM2.5 TB-01 (24h) · > 28,5 µg/m³',
      status: MarketStatus.resolving,
    ),
  ];

  int _countByStatus(MarketStatus status) =>
      _sessions.where((s) => s.status == status).length;

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Admin Mini (Demo)'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.md),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: c.brandSoft,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Text(
                'ROLE: ADMIN',
                style: AppTypography.labelBadge(c.brandPrimary),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Top Status Counters
          Row(
            children: [
              Expanded(
                child: _CounterTile(
                  count: _countByStatus(MarketStatus.open) + 2,
                  label: 'OPEN',
                  color: c.statusOpen,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _CounterTile(
                  count: _countByStatus(MarketStatus.locked) + 1,
                  label: 'LOCKED',
                  color: c.statusWarn,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: _CounterTile(
                  count: _countByStatus(MarketStatus.resolving),
                  label: 'RESOLVING',
                  color: c.statusWarn,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),

          // Quick Create Market Card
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
                  'Tạo phiên mới nhanh',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                const SizedBox(height: AppSpacing.md),

                // Topic dropdown
                _AdminSelectField<MarketTopic>(
                  label: 'Chủ đề',
                  value: _newTopic,
                  items: const [
                    DropdownMenuItem(
                      value: MarketTopic.rain,
                      child: Text('Mưa tích lũy (mm)'),
                    ),
                    DropdownMenuItem(
                      value: MarketTopic.temp,
                      child: Text('Nhiệt độ đỉnh (°C)'),
                    ),
                    DropdownMenuItem(
                      value: MarketTopic.aqi,
                      child: Text('Bụi mịn PM2.5 (µg/m³)'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _newTopic = v);
                  },
                ),
                const SizedBox(height: AppSpacing.sm),

                // Station dropdown
                _AdminSelectField<String>(
                  label: 'Khu vực / Trạm',
                  value: _newStation,
                  items: const [
                    DropdownMenuItem(
                      value: 'Quận 1 (Trạm Q1)',
                      child: Text('Quận 1 (Trạm Q1)'),
                    ),
                    DropdownMenuItem(
                      value: 'TP. Thủ Đức (Trạm TD)',
                      child: Text('TP. Thủ Đức (Trạm TD)'),
                    ),
                    DropdownMenuItem(
                      value: 'Tân Bình (Trạm TB-01)',
                      child: Text('Tân Bình (Trạm TB-01)'),
                    ),
                  ],
                  onChanged: (v) {
                    if (v != null) setState(() => _newStation = v);
                  },
                ),
                const SizedBox(height: AppSpacing.sm),

                Container(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  decoration: BoxDecoration(
                    color: c.bgSurfaceAlt,
                    borderRadius: AppSpacing.brMd,
                    border: Border.all(color: c.borderDefault),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Ngưỡng: > 1,0 mm',
                        style: AppTypography.body(c.textPrimary),
                      ),
                      Text(
                        'Odds: 1.8× / 2.1×',
                        style: AppTypography.bodyStrong(c.brandPrimary),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                PrimaryButton(
                  label: '+ Tạo & Mở phiên (OPEN)',
                  onPressed: () {
                    final topicLabel = switch (_newTopic) {
                      MarketTopic.rain => 'Mưa',
                      MarketTopic.temp => 'Nhiệt độ',
                      MarketTopic.aqi => 'PM2.5',
                    };
                    setState(() {
                      _sessions.insert(
                        0,
                        _AdminSessionRow(
                          title: '$topicLabel $_newStation · Mới tạo',
                          status: MarketStatus.open,
                        ),
                      );
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Đã phát hành phiên mới ở trạng thái OPEN'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),

          // Lifecycle Control Card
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
                  'Điều khiển vòng đời phiên',
                  style: AppTypography.titleCard(c.textPrimary),
                ),
                const SizedBox(height: AppSpacing.md),
                ...List.generate(_sessions.length, (index) {
                  final row = _sessions[index];
                  return StaggeredEntrance(
                    key: ValueKey('session-${row.title}'),
                    index: index,
                    offset: const Offset(0, 12),
                    child: Padding(
                      padding: EdgeInsets.only(
                        bottom: index < _sessions.length - 1 ? AppSpacing.md : 0,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(AppSpacing.md),
                        decoration: BoxDecoration(
                          color: c.bgSurfaceAlt,
                          borderRadius: AppSpacing.brMd,
                          border: Border.all(color: c.borderDefault),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    row.title,
                                    style: AppTypography.bodyStrong(c.textPrimary),
                                  ),
                                ),
                                const SizedBox(width: AppSpacing.sm),
                                StatusBadge(status: row.status),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.xs,
                              children: [
                                _LifecycleChip(
                                  label: 'Khóa (LOCKED)',
                                  color: c.statusWarn,
                                  onTap: () => setState(
                                    () => row.status = MarketStatus.locked,
                                  ),
                                ),
                                _LifecycleChip(
                                  label: 'Đối soát (SETTLED)',
                                  color: c.brandPrimary,
                                  onTap: () => setState(
                                    () => row.status = MarketStatus.settled,
                                  ),
                                ),
                                _LifecycleChip(
                                  label: 'VOID hoàn tiền',
                                  color: c.statusError,
                                  onTap: () => setState(
                                    () => row.status = MarketStatus.voided,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xl),

          // Manual Open-Meteo trigger button
          PrimaryButton(
            label: 'Chạy đối soát Open-Meteo (Demo)',
            backgroundColor: c.statusOpen,
            isLoading: _isSyncing,
            loadingLabel: 'Đang kéo dữ liệu Open-Meteo...',
            onPressed: () async {
              setState(() => _isSyncing = true);
              await Future<void>.delayed(const Duration(milliseconds: 700));
              if (!context.mounted) return;
              setState(() {
                _isSyncing = false;
                for (final s in _sessions) {
                  if (s.status == MarketStatus.resolving) {
                    s.status = MarketStatus.settled;
                  }
                }
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Đã đồng bộ số liệu Open-Meteo GMT+7 và chốt các phiên RESOLVING!',
                  ),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}

class _AdminSessionRow {
  final String title;
  MarketStatus status;

  _AdminSessionRow({required this.title, required this.status});
}

class _CounterTile extends StatelessWidget {
  final int count;
  final String label;
  final Color color;

  const _CounterTile({
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      decoration: BoxDecoration(
        color: c.bgSurface,
        borderRadius: AppSpacing.brMd,
        border: Border.all(color: c.borderDefault),
      ),
      child: Column(
        children: [
          AnimatedCounterText(
            value: count,
            formatter: (v) => '$v',
            style: AppTypography.h1(color),
          ),
          const SizedBox(height: 2),
          Text(label, style: AppTypography.labelBadge(c.textSecondary)),
        ],
      ),
    );
  }
}

class _AdminSelectField<T> extends StatelessWidget {
  final String label;
  final T value;
  final List<DropdownMenuItem<T>> items;
  final ValueChanged<T?> onChanged;

  const _AdminSelectField({
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    return InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: c.bgSurfaceAlt,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.md,
          vertical: 4,
        ),
        border: OutlineInputBorder(
          borderRadius: AppSpacing.brMd,
          borderSide: BorderSide(color: c.borderDefault),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: AppSpacing.brMd,
          borderSide: BorderSide(color: c.borderDefault),
        ),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<T>(
          value: value,
          isExpanded: true,
          dropdownColor: c.bgSurface,
          style: AppTypography.body(c.textPrimary),
          items: items,
          onChanged: onChanged,
        ),
      ),
    );
  }
}

class _LifecycleChip extends StatelessWidget {
  final String label;
  final Color color;
  final VoidCallback onTap;

  const _LifecycleChip({
    required this.label,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BounceTap(
      pressedScale: 0.92,
      haptic: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppSpacing.brSm,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: AppSpacing.brSm,
            border: Border.all(color: color.withValues(alpha: 0.45)),
          ),
          child: Text(
            label,
            style: AppTypography.labelBadge(color),
          ),
        ),
      ),
    );
  }
}
