import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_motion.dart';

/// Tactile bouncy scale wrapper for buttons, cards, and chips.
/// Also adds a subtle hover lift on desktop/web so motion is unmistakable on Chrome.
class BounceTap extends StatefulWidget {
  final Widget child;
  final double pressedScale;
  final bool enabled;
  final bool haptic;

  const BounceTap({
    super.key,
    required this.child,
    this.pressedScale = 0.92,
    this.enabled = true,
    this.haptic = false,
  });

  @override
  State<BounceTap> createState() => _BounceTapState();
}

class _BounceTapState extends State<BounceTap> {
  bool _pressed = false;
  bool _hovered = false;

  void _setPressed(bool value) {
    if (!widget.enabled || _pressed == value) return;
    if (value && widget.haptic) {
      HapticFeedback.selectionClick();
    }
    setState(() => _pressed = value);
  }

  @override
  Widget build(BuildContext context) {
    final targetScale = _pressed
        ? widget.pressedScale
        : (_hovered && widget.enabled ? 1.02 : 1.0);

    return MouseRegion(
      onEnter: (_) {
        if (widget.enabled) setState(() => _hovered = true);
      },
      onExit: (_) {
        if (_hovered) setState(() => _hovered = false);
      },
      child: Listener(
        behavior: HitTestBehavior.translucent,
        onPointerDown: (_) => _setPressed(true),
        onPointerUp: (_) => _setPressed(false),
        onPointerCancel: (_) => _setPressed(false),
        child: AnimatedScale(
          scale: targetScale,
          duration:
              _pressed ? AppMotion.tap : const Duration(milliseconds: 200),
          curve: _pressed ? Curves.easeOut : AppMotion.bounce,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Expressive staggered slide + fade + scale pop entrance for cards and list items.
class StaggeredEntrance extends StatefulWidget {
  final Widget child;
  final int index;
  final Duration? delay;
  final Duration duration;
  final Offset offset;

  const StaggeredEntrance({
    super.key,
    required this.child,
    this.index = 0,
    this.delay,
    this.duration = AppMotion.medium,
    this.offset = const Offset(0, 28),
  });

  @override
  State<StaggeredEntrance> createState() => _StaggeredEntranceState();
}

class _StaggeredEntranceState extends State<StaggeredEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _slideT;
  late final Animation<double> _scale;
  Timer? _delayTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _opacity = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.0, 0.6, curve: Curves.easeOut),
    );
    _slideT = CurvedAnimation(
      parent: _controller,
      curve: AppMotion.bounce,
    );
    _scale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: AppMotion.bounce),
    );

    final effectiveDelay = widget.delay ?? AppMotion.staggerDelay(widget.index);
    if (effectiveDelay == Duration.zero) {
      _controller.forward();
    } else {
      _delayTimer = Timer(effectiveDelay, () {
        if (mounted) _controller.forward();
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final dy = widget.offset.dy * (1 - _slideT.value);
        final dx = widget.offset.dx * (1 - _slideT.value);
        return Opacity(
          opacity: _opacity.value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(dx, dy),
            child: Transform.scale(
              scale: _scale.value,
              child: child,
            ),
          ),
        );
      },
      child: widget.child,
    );
  }
}

/// Smoothly counts integers from previous value to [value], with a lively
/// scale pop whenever the number updates.
class AnimatedCounterText extends StatefulWidget {
  final int value;
  final String Function(int value) formatter;
  final TextStyle style;
  final Duration duration;
  final bool popOnChange;
  final bool animateFromZeroOnInit;
  final TextAlign? textAlign;

  const AnimatedCounterText({
    super.key,
    required this.value,
    required this.formatter,
    required this.style,
    this.duration = AppMotion.medium,
    this.popOnChange = true,
    this.animateFromZeroOnInit = false,
    this.textAlign,
  });

  @override
  State<AnimatedCounterText> createState() => _AnimatedCounterTextState();
}

class _AnimatedCounterTextState extends State<AnimatedCounterText>
    with SingleTickerProviderStateMixin {
  late int _beginValue;
  late final AnimationController _popCtrl;
  late final Animation<double> _popScale;

  @override
  void initState() {
    super.initState();
    _beginValue = widget.animateFromZeroOnInit ? 0 : widget.value;
    _popCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 380),
    );
    _popScale = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween(begin: 1.0, end: 1.22)
            .chain(CurveTween(curve: Curves.easeOut)),
        weight: 35,
      ),
      TweenSequenceItem(
        tween: Tween(begin: 1.22, end: 1.0)
            .chain(CurveTween(curve: AppMotion.bounce)),
        weight: 65,
      ),
    ]).animate(_popCtrl);

    if (widget.animateFromZeroOnInit && widget.popOnChange) {
      _popCtrl.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(covariant AnimatedCounterText oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _beginValue = oldWidget.value;
      if (widget.popOnChange) {
        _popCtrl.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _popCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _popScale,
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(
          begin: _beginValue.toDouble(),
          end: widget.value.toDouble(),
        ),
        duration: widget.duration,
        curve: AppMotion.snappy,
        builder: (context, val, _) {
          return Text(
            widget.formatter(val.round()),
            textAlign: widget.textAlign,
            style: widget.style,
          );
        },
      ),
    );
  }
}

/// Pulsing radar dot for live OPEN / RESOLVING badges and unread indicators.
class PulseDot extends StatefulWidget {
  final Color color;
  final double size;
  final bool animate;

  const PulseDot({
    super.key,
    required this.color,
    this.size = 6,
    this.animate = true,
  });

  @override
  State<PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<PulseDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant PulseDot oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.animate && _controller.isAnimating) {
      _controller.stop();
      _controller.reset();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.animate) {
      return Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.color,
          shape: BoxShape.circle,
        ),
      );
    }

    return SizedBox(
      width: widget.size * 2.0,
      height: widget.size * 2.0,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          final t = _controller.value;
          final ringScale = 1.0 + t * 1.9;
          final ringOpacity = (1.0 - t).clamp(0.0, 1.0) * 0.85;
          return Stack(
            alignment: Alignment.center,
            children: [
              Transform.scale(
                scale: ringScale,
                child: Container(
                  width: widget.size,
                  height: widget.size,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: widget.color.withValues(alpha: ringOpacity),
                  ),
                ),
              ),
              Container(
                width: widget.size,
                height: widget.size,
                decoration: BoxDecoration(
                  color: widget.color,
                  shape: BoxShape.circle,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Continuous floating motion for hero icons (logo, crown, empty state).
class FloatingBob extends StatefulWidget {
  final Widget child;
  final double distance;
  final Duration duration;

  const FloatingBob({
    super.key,
    required this.child,
    this.distance = 6,
    this.duration = const Duration(milliseconds: 1800),
  });

  @override
  State<FloatingBob> createState() => _FloatingBobState();
}

class _FloatingBobState extends State<FloatingBob>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = Curves.easeInOutSine.transform(_controller.value);
        final dy = (t - 0.5) * 2 * widget.distance;
        return Transform.translate(
          offset: Offset(0, dy),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/// Periodic diagonal light-glint sweep across hero cards and primary buttons.
class ShimmerSweep extends StatefulWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final Color gleamColor;
  final Duration period;
  final bool enabled;

  const ShimmerSweep({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(16)),
    this.gleamColor = Colors.white,
    this.period = const Duration(milliseconds: 2800),
    this.enabled = true,
  });

  @override
  State<ShimmerSweep> createState() => _ShimmerSweepState();
}

class _ShimmerSweepState extends State<ShimmerSweep>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.period);
    if (widget.enabled) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant ShimmerSweep oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.enabled && !_controller.isAnimating) {
      _controller.repeat();
    } else if (!widget.enabled && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled) return widget.child;

    return ClipRRect(
      borderRadius: widget.borderRadius,
      child: Stack(
        children: [
          widget.child,
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  // Sweep during first 52% of cycle so the light glint is clearly visible
                  final t = (_controller.value / 0.52).clamp(0.0, 1.0);
                  if (_controller.value > 0.52) return const SizedBox.shrink();
                  final beginX = -2.2 + t * 4.4;
                  return DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment(beginX - 0.65, -0.4),
                        end: Alignment(beginX + 0.65, 0.4),
                        colors: [
                          widget.gleamColor.withValues(alpha: 0.0),
                          widget.gleamColor.withValues(alpha: 0.30),
                          widget.gleamColor.withValues(alpha: 0.0),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Horizontal damped shake for LOSE / error feedback.
/// Increment [triggerCount] to fire a shake.
class ShakeFeedback extends StatefulWidget {
  final int triggerCount;
  final Widget child;
  final double distance;

  const ShakeFeedback({
    super.key,
    required this.triggerCount,
    required this.child,
    this.distance = 13,
  });

  @override
  State<ShakeFeedback> createState() => _ShakeFeedbackState();
}

class _ShakeFeedbackState extends State<ShakeFeedback>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 520),
    );
    if (widget.triggerCount > 0) {
      _controller.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(covariant ShakeFeedback oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerCount != oldWidget.triggerCount &&
        widget.triggerCount > 0) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final t = _controller.value;
        final decay = 1.0 - t;
        final dx = math.sin(t * math.pi * 6) * widget.distance * decay;
        return Transform.translate(offset: Offset(dx, 0), child: child);
      },
      child: widget.child,
    );
  }
}

/// Pulsing glow halo behind hero icons (WIN trophy, coin star, Top #1 crown).
class PulsingHalo extends StatefulWidget {
  final Color color;
  final double size;
  final Widget child;
  final bool enabled;

  const PulsingHalo({
    super.key,
    required this.color,
    required this.child,
    this.size = 76,
    this.enabled = true,
  });

  @override
  State<PulsingHalo> createState() => _PulsingHaloState();
}

class _PulsingHaloState extends State<PulsingHalo>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );
    if (widget.enabled) {
      _controller.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(covariant PulsingHalo oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.enabled && !_controller.isAnimating) {
      _controller.repeat(reverse: true);
    } else if (!widget.enabled && _controller.isAnimating) {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          if (widget.enabled)
            AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = Curves.easeInOut.transform(_controller.value);
                final scale = 0.88 + t * 0.28;
                final alpha = 0.28 - t * 0.14;
                return Transform.scale(
                  scale: scale,
                  child: Container(
                    width: widget.size,
                    height: widget.size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: widget.color.withValues(alpha: alpha),
                    ),
                  ),
                );
              },
            ),
          widget.child,
        ],
      ),
    );
  }
}

/// Pure-Flutter celebratory confetti burst overlay for WIN and Reward moments.
/// Increment [triggerCount] to fire a fresh burst.
class CelebrationConfetti extends StatefulWidget {
  final int triggerCount;
  final Widget child;
  final List<Color>? colors;

  const CelebrationConfetti({
    super.key,
    required this.triggerCount,
    required this.child,
    this.colors,
  });

  @override
  State<CelebrationConfetti> createState() => _CelebrationConfettiState();
}

class _CelebrationConfettiState extends State<CelebrationConfetti>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late List<_ConfettiParticle> _particles;
  Timer? _startTimer;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: AppMotion.celebration,
    );
    _particles = _generateParticles(widget.triggerCount);
    if (widget.triggerCount > 0) {
      _startTimer = Timer(const Duration(milliseconds: 220), () {
        if (mounted) _controller.forward(from: 0);
      });
    }
  }

  @override
  void didUpdateWidget(covariant CelebrationConfetti oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.triggerCount != oldWidget.triggerCount &&
        widget.triggerCount > 0) {
      _startTimer?.cancel();
      _particles = _generateParticles(widget.triggerCount);
      _controller.forward(from: 0);
    }
  }

  List<_ConfettiParticle> _generateParticles(int seed) {
    final rng = math.Random(seed * 97 + 13);
    final palette = widget.colors ??
        const [
          Color(0xFF10B981), // Emerald
          Color(0xFFF59E0B), // Gold
          Color(0xFF0EA5E9), // Sky
          Color(0xFF8B5CF6), // Violet
          Color(0xFFF97316), // Orange
          Color(0xFFEC4899), // Pink
        ];
    return List.generate(65, (i) {
      final angle = -math.pi / 2 + (rng.nextDouble() - 0.5) * 2.1;
      final speed = 150 + rng.nextDouble() * 210;
      return _ConfettiParticle(
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed - 65,
        size: 7 + rng.nextDouble() * 7,
        rotationSpeed: (rng.nextDouble() - 0.5) * 9,
        flutterPhase: rng.nextDouble() * math.pi * 2,
        color: palette[i % palette.length],
        isCircle: i % 3 == 0,
      );
    });
  }

  @override
  void dispose() {
    _startTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                if (!_controller.isAnimating && _controller.value == 0) {
                  return const SizedBox.shrink();
                }
                if (_controller.value >= 1.0) {
                  return const SizedBox.shrink();
                }
                return CustomPaint(
                  painter: _ConfettiPainter(
                    particles: _particles,
                    progress: _controller.value,
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _ConfettiParticle {
  final double vx;
  final double vy;
  final double size;
  final double rotationSpeed;
  final double flutterPhase;
  final Color color;
  final bool isCircle;

  const _ConfettiParticle({
    required this.vx,
    required this.vy,
    required this.size,
    required this.rotationSpeed,
    required this.flutterPhase,
    required this.color,
    required this.isCircle,
  });
}

class _ConfettiPainter extends CustomPainter {
  final List<_ConfettiParticle> particles;
  final double progress;

  _ConfettiPainter({required this.particles, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final origin = Offset(size.width / 2, size.height * 0.45);
    final t = progress;
    // Stay vivid through most of the float, fade out gently in the final 30%
    final fade = t < 0.7 ? 1.0 : ((1.0 - t) / 0.3).clamp(0.0, 1.0);
    // Air drag slows the initial pop smoothly so ribbons hang & drift down
    final burstT = (1.0 - math.exp(-3.0 * t)) / 1.55;
    const gravity = 155.0;

    for (final p in particles) {
      final flutter = math.sin(t * 10 + p.flutterPhase) * 14 * t;
      final dx = origin.dx + p.vx * burstT + flutter;
      final dy = origin.dy + p.vy * burstT + gravity * t * t;
      final paint = Paint()..color = p.color.withValues(alpha: fade);

      canvas.save();
      canvas.translate(dx, dy);
      canvas.rotate(p.rotationSpeed * t);
      if (p.isCircle) {
        canvas.drawCircle(Offset.zero, p.size * 0.48, paint);
      } else {
        canvas.drawRRect(
          RRect.fromRectAndRadius(
            Rect.fromCenter(
              center: Offset.zero,
              width: p.size * 1.55,
              height: p.size * 0.65,
            ),
            const Radius.circular(2.5),
          ),
          paint,
        );
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _ConfettiPainter oldDelegate) =>
      oldDelegate.progress != progress;
}
