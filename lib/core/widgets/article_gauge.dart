import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Semi-circular dual-arc gauge with progressive animation for both the
/// outer max arc, inner value arc ([value] / [maxValue]), and numeric counter.
class ArticleGauge extends StatefulWidget {
  const ArticleGauge({
    super.key,
    required this.value,
    required this.maxValue,
    required this.subtitle,
    this.gaugeColor = AppColors.greenYellow,
    this.size = 270,
    this.duration = const Duration(milliseconds: 1600),
    this.curve = Curves.easeOutCubic,
  });

  final int value;
  final int maxValue;
  final String subtitle;
  final Color gaugeColor;
  final double size;
  final Duration duration;
  final Curve curve;

  @override
  State<ArticleGauge> createState() => _ArticleGaugeState();
}

class _ArticleGaugeState extends State<ArticleGauge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;
  Animation<double>? _routeAnimation;
  bool _started = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    _animation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;

    final routeAnim = ModalRoute.of(context)?.animation;
    if (routeAnim == null || routeAnim.status == AnimationStatus.completed) {
      _started = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.forward(from: 0);
      });
    } else if (_routeAnimation != routeAnim) {
      _routeAnimation?.removeStatusListener(_onRouteAnimationStatus);
      _routeAnimation = routeAnim;
      _routeAnimation!.addStatusListener(_onRouteAnimationStatus);
    }
  }

  void _onRouteAnimationStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && !_started && mounted) {
      _started = true;
      _routeAnimation?.removeStatusListener(_onRouteAnimationStatus);
      _controller.forward(from: 0);
    }
  }

  @override
  void didUpdateWidget(covariant ArticleGauge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value ||
        oldWidget.maxValue != widget.maxValue) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _routeAnimation?.removeStatusListener(_onRouteAnimationStatus);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final targetRatio = widget.maxValue > 0
        ? (widget.value / widget.maxValue).clamp(0.0, 1.0)
        : 0.0;

    return AnimatedBuilder(
      animation: _animation,
      builder: (context, _) {
        final progress = _animation.value;
        final animatedCount = (widget.value * progress).round();
        final animatedInnerRatio = targetRatio * progress;

        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: widget.size,
              height: widget.size * 0.78,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _DualArcGaugePainter(
                        outerProgress: progress,
                        innerProgress: animatedInnerRatio,
                        gaugeColor: widget.gaugeColor,
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(top: widget.size * 0.14),
                    child: Text(
                      '$animatedCount',
                      style: AppTypography.bigTitle(
                        fontSize: 52,
                        fontWeight: FontWeight.w700,
                        color: AppColors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.subtitle,
              style: AppTypography.textBase(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: AppColors.white.withValues(alpha: 0.88),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DualArcGaugePainter extends CustomPainter {
  const _DualArcGaugePainter({
    required this.outerProgress,
    required this.innerProgress,
    required this.gaugeColor,
  });

  final double outerProgress;
  final double innerProgress;
  final Color gaugeColor;

  static const double _startAngle = 145 * math.pi / 180;
  static const double _fullSweep = 250 * math.pi / 180;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height * 0.62);
    final outerRadius = (size.width / 2) - 12;
    final innerRadius = outerRadius - 21;

    // Outer gauge (always animates to 100% / max)
    final outerRect = Rect.fromCircle(center: center, radius: outerRadius);
    final outerPaint = Paint()
      ..color = gaugeColor
      ..strokeWidth = 11
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    if (outerProgress > 0) {
      canvas.drawArc(
        outerRect,
        _startAngle,
        _fullSweep * outerProgress,
        false,
        outerPaint,
      );
    }

    // Inner gauge subtle track (full 350 range)
    final innerRect = Rect.fromCircle(center: center, radius: innerRadius);
    final trackShader = LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        gaugeColor.withValues(alpha: 0.14),
        gaugeColor.withValues(alpha: 0.02),
      ],
    ).createShader(innerRect);

    final innerTrackPaint = Paint()
      ..shader = trackShader
      ..strokeWidth = 22
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    canvas.drawArc(innerRect, _startAngle, _fullSweep, false, innerTrackPaint);

    // Inner gauge active value arc (value / maxValue, e.g. 130 / 350)
    if (innerProgress > 0) {
      final activeShader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          gaugeColor.withValues(alpha: 0.44),
          gaugeColor.withValues(alpha: 0.14),
        ],
      ).createShader(innerRect);

      final innerActivePaint = Paint()
        ..shader = activeShader
        ..strokeWidth = 22
        ..strokeCap = StrokeCap.round
        ..style = PaintingStyle.stroke;

      canvas.drawArc(
        innerRect,
        _startAngle,
        _fullSweep * innerProgress,
        false,
        innerActivePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DualArcGaugePainter oldDelegate) {
    return oldDelegate.outerProgress != outerProgress ||
        oldDelegate.innerProgress != innerProgress ||
        oldDelegate.gaugeColor != gaugeColor;
  }
}
