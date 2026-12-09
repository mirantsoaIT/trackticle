import 'dart:async';
import 'package:flutter/material.dart';

/// Animates [child] with a smooth fade-in and upward slide as soon as it
/// becomes visible inside its nearest [Scrollable] viewport.
class FadeUpItem extends StatefulWidget {
  const FadeUpItem({
    super.key,
    required this.child,
    this.index = 0,
    this.duration = const Duration(milliseconds: 500),
    this.offsetY = 36,
    this.bottomInset = 0,
    this.curve = Curves.easeOutCubic,
  });

  final Widget child;
  final int index;
  final Duration duration;
  final double offsetY;

  /// Extra bottom margin (e.g. for a floating bottom nav bar) before
  /// considering the item visible.
  final double bottomInset;
  final Curve curve;

  @override
  State<FadeUpItem> createState() => _FadeUpItemState();
}

class _FadeUpItemState extends State<FadeUpItem>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _opacity;
  late final Animation<double> _translateY;

  ScrollPosition? _scrollPosition;
  Animation<double>? _routeAnimation;
  Timer? _delayTimer;
  bool _triggered = false;
  bool _checkScheduled = false;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );
    final curved = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );
    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(curved);
    _translateY = Tween<double>(begin: widget.offsetY, end: 0.0).animate(curved);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final newPosition = Scrollable.maybeOf(context)?.position;
    if (_scrollPosition != newPosition) {
      _scrollPosition?.removeListener(_scheduleVisibilityCheck);
      _scrollPosition = newPosition;
      _scrollPosition?.addListener(_scheduleVisibilityCheck);
    }

    if (_triggered) return;

    final routeAnim = ModalRoute.of(context)?.animation;
    if (routeAnim == null || routeAnim.status == AnimationStatus.completed) {
      _scheduleVisibilityCheck();
    } else if (_routeAnimation != routeAnim) {
      _routeAnimation?.removeStatusListener(_onRouteStatus);
      _routeAnimation = routeAnim;
      _routeAnimation!.addStatusListener(_onRouteStatus);
    }
  }

  @override
  void didUpdateWidget(covariant FadeUpItem oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_triggered) {
      _scheduleVisibilityCheck();
    }
  }

  void _onRouteStatus(AnimationStatus status) {
    if (status == AnimationStatus.completed && mounted && !_triggered) {
      _routeAnimation?.removeStatusListener(_onRouteStatus);
      _scheduleVisibilityCheck();
    }
  }

  void _scheduleVisibilityCheck() {
    if (_triggered || _checkScheduled || !mounted) return;
    _checkScheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkScheduled = false;
      _checkVisibility();
    });
  }

  void _checkVisibility() {
    if (_triggered || !mounted) return;

    final renderObject = context.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.hasSize) return;

    final scrollableState = Scrollable.maybeOf(context);
    if (scrollableState == null) {
      _startAnimation();
      return;
    }

    final viewportRender = scrollableState.context.findRenderObject();
    if (viewportRender is! RenderBox || !viewportRender.hasSize) {
      _startAnimation();
      return;
    }

    final itemTop =
        renderObject.localToGlobal(Offset.zero, ancestor: viewportRender).dy;
    final visibleBottom = viewportRender.size.height - widget.bottomInset;

    if (itemTop <= visibleBottom - 24) {
      _startAnimation();
    }
  }

  void _startAnimation() {
    if (_triggered || !mounted) return;
    _triggered = true;
    _scrollPosition?.removeListener(_scheduleVisibilityCheck);

    final delayMs = (widget.index.clamp(0, 5)) * 55;
    if (delayMs == 0) {
      _controller.forward();
    } else {
      _delayTimer = Timer(Duration(milliseconds: delayMs), () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _delayTimer?.cancel();
    _routeAnimation?.removeStatusListener(_onRouteStatus);
    _scrollPosition?.removeListener(_scheduleVisibilityCheck);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        return Opacity(
          opacity: _opacity.value,
          child: Transform.translate(
            offset: Offset(0, _translateY.value),
            child: child,
          ),
        );
      },
    );
  }
}
