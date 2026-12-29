import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// 8 bậc chữ Be Vietnam Pro theo Design System Starter v1.0
class AppTypography {
  AppTypography._();

  static TextStyle _base({
    required double fontSize,
    required double lineHeightPx,
    required FontWeight fontWeight,
    Color? color,
  }) {
    return GoogleFonts.beVietnamPro(
      fontSize: fontSize,
      height: lineHeightPx / fontSize,
      fontWeight: fontWeight,
      color: color,
    );
  }

  /// Display/Balance: 32 / 38 · ExtraBold (w800)
  static TextStyle displayBalance([Color? color]) => _base(
        fontSize: 32,
        lineHeightPx: 38,
        fontWeight: FontWeight.w800,
        color: color,
      );

  /// Heading/H1: 22 / 28 · Bold (w700)
  static TextStyle h1([Color? color]) => _base(
        fontSize: 22,
        lineHeightPx: 28,
        fontWeight: FontWeight.w700,
        color: color,
      );

  /// Heading/H2: 18 / 24 · Bold (w700)
  static TextStyle h2([Color? color]) => _base(
        fontSize: 18,
        lineHeightPx: 24,
        fontWeight: FontWeight.w700,
        color: color,
      );

  /// Title/Card: 15 / 22 · SemiBold (w600)
  static TextStyle titleCard([Color? color]) => _base(
        fontSize: 15,
        lineHeightPx: 22,
        fontWeight: FontWeight.w600,
        color: color,
      );

  /// Body/Default: 14 / 20 · Regular (w400)
  static TextStyle body([Color? color]) => _base(
        fontSize: 14,
        lineHeightPx: 20,
        fontWeight: FontWeight.w400,
        color: color,
      );

  /// Body/Medium: 14 / 20 · SemiBold (w600)
  static TextStyle bodyStrong([Color? color]) => _base(
        fontSize: 14,
        lineHeightPx: 20,
        fontWeight: FontWeight.w600,
        color: color,
      );

  /// Numeric/Odds: 15 / 18 · Bold (w700)
  static TextStyle numericOdds([Color? color]) => _base(
        fontSize: 15,
        lineHeightPx: 18,
        fontWeight: FontWeight.w700,
        color: color,
      );

  /// Caption/Default: 12 / 16 · Regular (w400)
  static TextStyle caption([Color? color]) => _base(
        fontSize: 12,
        lineHeightPx: 16,
        fontWeight: FontWeight.w400,
        color: color,
      );

  /// Label/Badge: 11 / 14 · SemiBold (w600)
  static TextStyle labelBadge([Color? color]) => _base(
        fontSize: 11,
        lineHeightPx: 14,
        fontWeight: FontWeight.w600,
        color: color,
      );
}
