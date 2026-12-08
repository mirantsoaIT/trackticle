import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../home/presentation/pages/home_page.dart';

/// Animated splash screen:
/// 1. Plays the bouncing Lottie logo once on [AppColors.blackGreen].
/// 2. Types out "Trackticle" (in [AppColors.lightGrey] with green dot on 'i').
/// 3. Transitions upward via a wave reveal into [HomePage].
class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  static const String _brandText = 'Trackticle';

  late final AnimationController _lottieController;
  late final AnimationController _typingController;
  bool _navigated = false;

  @override
  void initState() {
    super.initState();
    _lottieController = AnimationController(vsync: this);
    _typingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    );

    _lottieController.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted) {
        _typingController.forward();
      }
    });

    _typingController.addStatusListener((status) {
      if (status == AnimationStatus.completed && mounted && !_navigated) {
        _navigated = true;
        _navigateToHomeWithWave();
      }
    });
  }

  void _navigateToHomeWithWave() {
    Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 850),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const HomePage(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeInOutCubic,
          );
          return AnimatedBuilder(
            animation: curved,
            builder: (context, _) {
              return ClipPath(
                clipper: _UpwardWaveClipper(progress: curved.value),
                child: child,
              );
            },
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _lottieController.dispose();
    _typingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.blackGreen,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: 170,
              height: 170,
              child: Lottie.asset(
                'assets/lotties/trackticle_logo.json',
                controller: _lottieController,
                repeat: false,
                delegates: LottieDelegates(
                  values: [
                    ValueDelegate.color(
                      const ['ParcelBox', '**'],
                      value: AppColors.lightGrey,
                    ),
                  ],
                ),
                onLoaded: (composition) {
                  _lottieController
                    ..duration = composition.duration
                    ..forward();
                },
              ),
            ),
            const SizedBox(height: 16),
            AnimatedBuilder(
              animation: _typingController,
              builder: (context, _) {
                final charCount =
                    (_typingController.value * _brandText.length).round();
                return _TrackticleWordmark(visibleLength: charCount);
              },
            ),
          ],
        ),
      ),
    );
  }
}

/// Renders the "Trackticle" wordmark up to [visibleLength] characters,
/// matching the reference style in [AppColors.lightGrey] with a green dot
/// above the 'i'.
class _TrackticleWordmark extends StatelessWidget {
  const _TrackticleWordmark({required this.visibleLength});

  final int visibleLength;

  static const String _fullWord = 'Trackticle';

  @override
  Widget build(BuildContext context) {
    if (visibleLength <= 0) {
      return const SizedBox(height: 44);
    }

    final textStyle = AppTypography.bigTitle(
      fontSize: 34,
      fontWeight: FontWeight.w700,
      color: AppColors.lightGrey,
      letterSpacing: -0.6,
    );

    final shown = _fullWord.substring(
      0,
      visibleLength.clamp(0, _fullWord.length),
    );

    const iIndex = 6; // "Trackt[i]cle"
    if (shown.length <= iIndex) {
      return SizedBox(
        height: 44,
        child: Text(shown, style: textStyle),
      );
    }

    final beforeI = shown.substring(0, iIndex);
    final afterI = shown.substring(iIndex + 1);

    return SizedBox(
      height: 44,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Text(beforeI, style: textStyle),
          Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.topCenter,
            children: [
              Text('\u0131', style: textStyle),
              Positioned(
                top: 4,
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: Color(0xFF10A86D),
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            ],
          ),
          if (afterI.isNotEmpty) Text(afterI, style: textStyle),
        ],
      ),
    );
  }
}

/// Clips the incoming [HomePage] with an upward-sweeping sinusoidal wave.
class _UpwardWaveClipper extends CustomClipper<Path> {
  const _UpwardWaveClipper({required this.progress});

  final double progress;

  @override
  Path getClip(Size size) {
    if (progress <= 0) return Path();
    if (progress >= 1) {
      return Path()..addRect(Offset.zero & size);
    }

    final baseTop = size.height * (1.0 - progress);
    final waveAmplitude = 34.0 * math.sin(progress * math.pi);

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(0, baseTop);

    const segments = 24;
    for (var i = 0; i <= segments; i++) {
      final t = i / segments;
      final x = size.width * t;
      final y = baseTop +
          math.sin(t * math.pi * 2 + progress * math.pi * 1.5) * waveAmplitude;
      path.lineTo(x, y);
    }

    path
      ..lineTo(size.width, size.height)
      ..close();
    return path;
  }

  @override
  bool shouldReclip(covariant _UpwardWaveClipper oldClipper) {
    return oldClipper.progress != progress;
  }
}

