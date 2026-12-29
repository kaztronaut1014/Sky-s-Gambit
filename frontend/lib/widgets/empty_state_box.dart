import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class EmptyStateBox extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String? ctaLabel;
  final VoidCallback? onCtaTap;

  const EmptyStateBox({
    super.key,
    this.icon = Icons.inbox_outlined,
    required this.title,
    required this.subtitle,
    this.ctaLabel,
    this.onCtaTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    return StaggeredEntrance(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppSpacing.xxl),
        decoration: BoxDecoration(
          color: c.bgSurface,
          borderRadius: AppSpacing.brLg,
          border: Border.all(
            color: c.borderDefault,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingBob(
              distance: 4,
              child: Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: c.bgSurfaceAlt,
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, color: c.textSecondary, size: 24),
              ),
            ),
            const SizedBox(height: AppSpacing.md),
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTypography.titleCard(c.textPrimary),
            ),
            const SizedBox(height: AppSpacing.xs),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: AppTypography.body(c.textSecondary),
            ),
            if (ctaLabel != null && onCtaTap != null) ...[
              const SizedBox(height: AppSpacing.lg),
              BounceTap(
                pressedScale: 0.94,
                haptic: true,
                child: OutlinedButton(
                  onPressed: onCtaTap,
                  style: OutlinedButton.styleFrom(
                    foregroundColor: c.brandPrimary,
                    side: BorderSide(color: c.brandPrimary),
                    shape: RoundedRectangleBorder(
                      borderRadius: AppSpacing.brMd,
                    ),
                  ),
                  child: Text(
                    ctaLabel!,
                    style: AppTypography.bodyStrong(c.brandPrimary),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
