import 'package:flutter/material.dart';

@immutable
class AppColors extends ThemeExtension<AppColors> {
  final Color bgCanvas;
  final Color bgSurface;
  final Color bgSurfaceAlt;
  final Color borderDefault;
  final Color textPrimary;
  final Color textSecondary;
  final Color brandPrimary;
  final Color brandSoft;
  final Color statusOpen;
  final Color statusWarn;
  final Color statusError;
  final Color statusNeutral;
  final Color topicRain;
  final Color topicTemp;
  final Color topicAqi;
  final Color accentGold;

  const AppColors({
    required this.bgCanvas,
    required this.bgSurface,
    required this.bgSurfaceAlt,
    required this.borderDefault,
    required this.textPrimary,
    required this.textSecondary,
    required this.brandPrimary,
    required this.brandSoft,
    required this.statusOpen,
    required this.statusWarn,
    required this.statusError,
    required this.statusNeutral,
    required this.topicRain,
    required this.topicTemp,
    required this.topicAqi,
    required this.accentGold,
  });

  /// Light Theme Tokens (Design System Starter v1.0)
  static const light = AppColors(
    bgCanvas: Color(0xFFF6F8FB),
    bgSurface: Color(0xFFFFFFFF),
    bgSurfaceAlt: Color(0xFFEDF2F7),
    borderDefault: Color(0xFFE2E8F0),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    brandPrimary: Color(0xFF0284C7),
    brandSoft: Color(0xFFE0F2FE),
    statusOpen: Color(0xFF16A34A),
    statusWarn: Color(0xFFD97706),
    statusError: Color(0xFFDC2626),
    statusNeutral: Color(0xFF64748B),
    topicRain: Color(0xFF0284C7),
    topicTemp: Color(0xFFEA580C),
    topicAqi: Color(0xFF7C3AED),
    accentGold: Color(0xFFD97706),
  );

  /// Dark Theme Tokens (Design System Starter v1.0)
  static const dark = AppColors(
    bgCanvas: Color(0xFF0B1220),
    bgSurface: Color(0xFF131D31),
    bgSurfaceAlt: Color(0xFF1C2942),
    borderDefault: Color(0xFF24324A),
    textPrimary: Color(0xFFF1F5F9),
    textSecondary: Color(0xFF94A3B8),
    brandPrimary: Color(0xFF38BDF8),
    brandSoft: Color(0xFF0C2D48),
    statusOpen: Color(0xFF4ADE80),
    statusWarn: Color(0xFFFBBF24),
    statusError: Color(0xFFF87171),
    statusNeutral: Color(0xFF94A3B8),
    topicRain: Color(0xFF38BDF8),
    topicTemp: Color(0xFFFB923C),
    topicAqi: Color(0xFFA78BFA),
    accentGold: Color(0xFFFCD34D),
  );

  @override
  AppColors copyWith({
    Color? bgCanvas,
    Color? bgSurface,
    Color? bgSurfaceAlt,
    Color? borderDefault,
    Color? textPrimary,
    Color? textSecondary,
    Color? brandPrimary,
    Color? brandSoft,
    Color? statusOpen,
    Color? statusWarn,
    Color? statusError,
    Color? statusNeutral,
    Color? topicRain,
    Color? topicTemp,
    Color? topicAqi,
    Color? accentGold,
  }) {
    return AppColors(
      bgCanvas: bgCanvas ?? this.bgCanvas,
      bgSurface: bgSurface ?? this.bgSurface,
      bgSurfaceAlt: bgSurfaceAlt ?? this.bgSurfaceAlt,
      borderDefault: borderDefault ?? this.borderDefault,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      brandPrimary: brandPrimary ?? this.brandPrimary,
      brandSoft: brandSoft ?? this.brandSoft,
      statusOpen: statusOpen ?? this.statusOpen,
      statusWarn: statusWarn ?? this.statusWarn,
      statusError: statusError ?? this.statusError,
      statusNeutral: statusNeutral ?? this.statusNeutral,
      topicRain: topicRain ?? this.topicRain,
      topicTemp: topicTemp ?? this.topicTemp,
      topicAqi: topicAqi ?? this.topicAqi,
      accentGold: accentGold ?? this.accentGold,
    );
  }

  @override
  AppColors lerp(ThemeExtension<AppColors>? other, double t) {
    if (other is! AppColors) return this;
    return AppColors(
      bgCanvas: Color.lerp(bgCanvas, other.bgCanvas, t)!,
      bgSurface: Color.lerp(bgSurface, other.bgSurface, t)!,
      bgSurfaceAlt: Color.lerp(bgSurfaceAlt, other.bgSurfaceAlt, t)!,
      borderDefault: Color.lerp(borderDefault, other.borderDefault, t)!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      brandPrimary: Color.lerp(brandPrimary, other.brandPrimary, t)!,
      brandSoft: Color.lerp(brandSoft, other.brandSoft, t)!,
      statusOpen: Color.lerp(statusOpen, other.statusOpen, t)!,
      statusWarn: Color.lerp(statusWarn, other.statusWarn, t)!,
      statusError: Color.lerp(statusError, other.statusError, t)!,
      statusNeutral: Color.lerp(statusNeutral, other.statusNeutral, t)!,
      topicRain: Color.lerp(topicRain, other.topicRain, t)!,
      topicTemp: Color.lerp(topicTemp, other.topicTemp, t)!,
      topicAqi: Color.lerp(topicAqi, other.topicAqi, t)!,
      accentGold: Color.lerp(accentGold, other.accentGold, t)!,
    );
  }
}

extension AppColorsContext on BuildContext {
  AppColors get colors =>
      Theme.of(this).extension<AppColors>() ?? AppColors.light;

  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;
}
