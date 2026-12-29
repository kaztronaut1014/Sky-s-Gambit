import 'package:flutter/material.dart';
import '../animations/animated_widgets.dart';
import '../animations/app_motion.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

class AppBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final c = context.colors;

    const items = [
      (icon: Icons.home_outlined, activeIcon: Icons.home_rounded, label: 'Trang chủ'),
      (icon: Icons.receipt_long_outlined, activeIcon: Icons.receipt_long_rounded, label: 'Dự đoán'),
      (icon: Icons.account_balance_wallet_outlined, activeIcon: Icons.account_balance_wallet_rounded, label: 'Ví điểm'),
      (icon: Icons.person_outline_rounded, activeIcon: Icons.person_rounded, label: 'Hồ sơ'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: c.bgSurface,
        border: Border(
          top: BorderSide(color: c.borderDefault, width: 1),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 64,
          child: Row(
            children: List.generate(items.length, (index) {
              final selected = index == currentIndex;
              final item = items[index];
              final color = selected ? c.brandPrimary : c.textSecondary;

              return Expanded(
                child: BounceTap(
                  pressedScale: 0.9,
                  haptic: true,
                  child: InkWell(
                    onTap: () => onTap(index),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AnimatedSlide(
                          offset: selected
                              ? const Offset(0, -0.1)
                              : Offset.zero,
                          duration: AppMotion.normal,
                          curve: AppMotion.bounce,
                          child: AnimatedContainer(
                            duration: AppMotion.normal,
                            curve: AppMotion.bounce,
                            padding: EdgeInsets.symmetric(
                              horizontal: selected ? 16 : 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  selected ? c.brandSoft : Colors.transparent,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: AnimatedScale(
                              scale: selected ? 1.2 : 1.0,
                              duration: AppMotion.normal,
                              curve: AppMotion.bounce,
                              child: AnimatedSwitcher(
                                duration: AppMotion.fast,
                                child: Icon(
                                  selected ? item.activeIcon : item.icon,
                                  key: ValueKey('$index-$selected'),
                                  size: 22,
                                  color: color,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 3),
                        AnimatedDefaultTextStyle(
                          duration: AppMotion.fast,
                          style: AppTypography.labelBadge(color).copyWith(
                            fontWeight:
                                selected ? FontWeight.w700 : FontWeight.w500,
                          ),
                          child: Text(item.label),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
