import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../theme/app_colors.dart';
import '../theme/app_spacing.dart';
import '../theme/app_typography.dart';

class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isDisabled;
  final String? loadingLabel;
  final Color? backgroundColor;
  final IconData? leadingIcon;

  const PrimaryButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.isDisabled = false,
    this.loadingLabel,
    this.backgroundColor,
    this.leadingIcon,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;
    final isDark = context.isDarkMode;

    final effectiveDisabled = isDisabled || onPressed == null;
    final activeBg = backgroundColor ?? c.brandPrimary;
    final activeFg = backgroundColor != null
        ? Colors.white
        : (isDark ? const Color(0xFF061320) : Colors.white);

    final disabledBg = c.bgSurfaceAlt;
    final disabledFg = c.textSecondary.withValues(alpha: 0.7);

    return BounceTap(
      enabled: !effectiveDisabled && !isLoading,
      pressedScale: 0.93,
      haptic: true,
      child: ShimmerSweep(
        enabled: !effectiveDisabled && !isLoading,
        borderRadius: AppSpacing.brMd,
        period: const Duration(milliseconds: 3200),
        child: SizedBox(
          width: double.infinity,
          height: 48,
          child: ElevatedButton(
          onPressed: (effectiveDisabled || isLoading) ? null : onPressed,
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: activeBg,
            foregroundColor: activeFg,
            disabledBackgroundColor: isLoading ? activeBg : disabledBg,
            disabledForegroundColor: isLoading ? activeFg : disabledFg,
            shape: RoundedRectangleBorder(
              borderRadius: AppSpacing.brMd,
            ),
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          ),
          child: AnimatedSwitcher(
            duration: AppMotion.fast,
            switchInCurve: AppMotion.bounce,
            switchOutCurve: Curves.easeIn,
            transitionBuilder: (child, anim) => FadeTransition(
              opacity: anim,
              child: ScaleTransition(
                scale: Tween<double>(begin: 0.9, end: 1.0).animate(anim),
                child: child,
              ),
            ),
            child: isLoading
                ? Row(
                    key: const ValueKey('loading'),
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2.2,
                          valueColor: AlwaysStoppedAnimation<Color>(activeFg),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        loadingLabel ?? 'Đang ghi nhận...',
                        style: AppTypography.bodyStrong(activeFg),
                      ),
                    ],
                  )
                : Row(
                    key: ValueKey('idle-$label'),
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (leadingIcon != null) ...[
                        Icon(leadingIcon, size: 18),
                        const SizedBox(width: AppSpacing.sm),
                      ],
                      Flexible(
                        child: Text(
                          label,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bodyStrong(
                            effectiveDisabled ? disabledFg : activeFg,
                          ),
                        ),
                      ),
                    ],
                  ),
            ),
          ),
        ),
      ),
    );
  }
}
