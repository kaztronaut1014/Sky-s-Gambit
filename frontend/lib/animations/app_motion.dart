import 'package:flutter/material.dart';

/// Centralized motion tokens tuned for an expressive, game-like prediction UI.
class AppMotion {
  AppMotion._();

  // Durations: snappy for interactive controls, expressive for showcase effects
  static const Duration tap = Duration(milliseconds: 85);
  static const Duration fast = Duration(milliseconds: 170);
  static const Duration normal = Duration(milliseconds: 280);
  static const Duration medium = Duration(milliseconds: 460);
  static const Duration slow = Duration(milliseconds: 900);
  static const Duration celebration = Duration(milliseconds: 3200);

  // Curves
  static const Curve bounce = Curves.easeOutBack;
  static const Curve spring = Curves.elasticOut;
  static const Curve snappy = Curves.easeOutCubic;
  static const Curve smooth = Curves.easeInOutCubic;

  /// Stagger delay starts nearly immediately so new screens never feel blank/delayed.
  static Duration staggerDelay(
    int index, {
    int initialMs = 30,
    int stepMs = 60,
    int maxIndex = 8,
  }) {
    final clamped = index.clamp(0, maxIndex);
    return Duration(milliseconds: initialMs + clamped * stepMs);
  }
}

/// Crisp slide + fade + subtle scale page route with zero sluggishness.
class AppPageRoute<T> extends PageRouteBuilder<T> {
  final WidgetBuilder builder;

  AppPageRoute({required this.builder})
      : super(
          transitionDuration: const Duration(milliseconds: 260),
          reverseTransitionDuration: const Duration(milliseconds: 210),
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            final curved = CurvedAnimation(
              parent: animation,
              curve: AppMotion.snappy,
              reverseCurve: Curves.easeInCubic,
            );
            final slide = Tween<Offset>(
              begin: const Offset(0.10, 0),
              end: Offset.zero,
            ).animate(curved);
            final scale = Tween<double>(begin: 0.96, end: 1.0).animate(curved);

            return FadeTransition(
              opacity: curved,
              child: SlideTransition(
                position: slide,
                child: ScaleTransition(
                  scale: scale,
                  child: child,
                ),
              ),
            );
          },
        );
}
