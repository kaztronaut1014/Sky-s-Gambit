import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../data/mock_ui_data.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';
import '../widgets/app_text_field.dart';
import '../widgets/primary_button.dart';
import 'main_shell_screen.dart';

class OnboardingRegionScreen extends StatefulWidget {
  final bool isFromHome;
  final ValueNotifier<ThemeMode>? themeNotifier;

  const OnboardingRegionScreen({
    super.key,
    this.isFromHome = false,
    this.themeNotifier,
  });

  @override
  State<OnboardingRegionScreen> createState() => _OnboardingRegionScreenState();
}

class _OnboardingRegionScreenState extends State<OnboardingRegionScreen> {
  String _selectedId = 'q1';
  String _searchQuery = '';

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    final filteredRegions = MockUiData.regions.where((r) {
      if (_searchQuery.trim().isEmpty) return true;
      final q = _searchQuery.toLowerCase();
      return r.name.toLowerCase().contains(q) ||
          r.stationDesc.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isFromHome ? 'Đổi khu vực theo dõi' : 'Thiết lập ban đầu'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: c.brandSoft,
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  'Bước 2/2 · Không cần GPS',
                  style: AppTypography.labelBadge(c.brandPrimary),
                ),
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                'Chọn khu vực bạn quan tâm',
                style: AppTypography.h1(c.textPrimary),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                'Dùng để ưu tiên hiển thị phiên & thông báo 06:00 sáng theo múi giờ địa phương.',
                style: AppTypography.body(c.textSecondary),
              ),
              const SizedBox(height: AppSpacing.lg),

              AppTextField(
                hintText: 'Tìm quận / trạm đo TP.HCM...',
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: c.textSecondary,
                  size: 20,
                ),
                onChanged: (v) => setState(() => _searchQuery = v),
              ),
              const SizedBox(height: AppSpacing.md),

              Expanded(
                child: ListView.separated(
                  itemCount: filteredRegions.length,
                  separatorBuilder: (_, _) =>
                      const SizedBox(height: AppSpacing.sm),
                  itemBuilder: (context, index) {
                    final region = filteredRegions[index];
                    final selected = _selectedId == region.id;

                    return StaggeredEntrance(
                      key: ValueKey('region-${region.id}'),
                      index: index,
                      offset: const Offset(0, 14),
                      child: BounceTap(
                        pressedScale: 0.97,
                        haptic: true,
                        child: InkWell(
                          borderRadius: AppSpacing.brLg,
                          onTap: () => setState(() => _selectedId = region.id),
                          child: AnimatedContainer(
                            duration: AppMotion.fast,
                            curve: AppMotion.snappy,
                            padding: const EdgeInsets.all(AppSpacing.lg),
                            decoration: BoxDecoration(
                              color: selected ? c.brandSoft : c.bgSurface,
                              borderRadius: AppSpacing.brLg,
                              border: Border.all(
                                color: selected ? c.brandPrimary : c.borderDefault,
                                width: selected ? 1.5 : 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        region.name,
                                        style: AppTypography.titleCard(
                                          selected
                                              ? c.brandPrimary
                                              : c.textPrimary,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        region.stationDesc,
                                        style: AppTypography.caption(
                                          c.textSecondary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                AnimatedSwitcher(
                                  duration: AppMotion.fast,
                                  switchInCurve: AppMotion.bounce,
                                  transitionBuilder: (child, anim) =>
                                      ScaleTransition(scale: anim, child: child),
                                  child: Icon(
                                    selected
                                        ? Icons.radio_button_checked_rounded
                                        : Icons.radio_button_off_rounded,
                                    key: ValueKey('${region.id}-$selected'),
                                    color: selected
                                        ? c.brandPrimary
                                        : c.textSecondary,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: AppSpacing.md),

              PrimaryButton(
                label: widget.isFromHome ? 'Áp dụng khu vực' : 'Bắt đầu khám phá',
                onPressed: () {
                  final picked = MockUiData.regions.firstWhere(
                    (r) => r.id == _selectedId,
                    orElse: () => MockUiData.regions.first,
                  );
                  final shortDisplay =
                      '${picked.name.split(' (').first}, TP.HCM';

                  if (widget.isFromHome) {
                    Navigator.of(context).pop(shortDisplay);
                  } else {
                    Navigator.of(context).pushReplacement(
                      AppPageRoute(
                        builder: (_) => MainShellScreen(
                          themeNotifier: widget.themeNotifier,
                        ),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
