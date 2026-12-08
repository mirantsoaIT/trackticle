import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Reusable parcel list card with smooth accordion expand/collapse animation
/// revealing the route map, reference ID, origin/destination, dates, and
/// forwarder contact actions.
class ColisItemCard extends StatelessWidget {
  const ColisItemCard({
    super.key,
    required this.title,
    required this.referenceId,
    required this.statusLabel,
    required this.fromAddress,
    required this.toAddress,
    required this.departureDate,
    required this.estimatedDate,
    required this.partnerName,
    this.isExpanded = false,
    this.onTap,
    this.onMessageTap,
    this.onCallTap,
    this.backgroundColor = AppColors.grey2,
    this.backgroundImageAsset,
    this.backgroundImageOpacity = 0.22,
    this.partnerLogoAsset,
  });

  final String title;
  final String referenceId;
  final String statusLabel;
  final String fromAddress;
  final String toAddress;
  final String departureDate;
  final String estimatedDate;
  final String partnerName;
  final bool isExpanded;
  final VoidCallback? onTap;
  final VoidCallback? onMessageTap;
  final VoidCallback? onCallTap;
  final Color backgroundColor;
  final String? backgroundImageAsset;
  final double backgroundImageOpacity;
  final String? partnerLogoAsset;

  static const Duration _animDuration = Duration(milliseconds: 340);
  static const Curve _animCurve = Curves.easeOutCubic;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(48),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(48),
        child: Stack(
          children: [
            if (backgroundImageAsset != null)
              Positioned.fill(
                child: IgnorePointer(
                  child: Opacity(
                    opacity: backgroundImageOpacity,
                    child: Image.asset(
                      backgroundImageAsset!,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Collapsed header row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bigTitle(
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: const BoxDecoration(
                          color: AppColors.greenYellow,
                          shape: BoxShape.circle,
                        ),
                        child: AnimatedRotation(
                          turns: isExpanded ? 0.5 : 0.0,
                          duration: _animDuration,
                          curve: _animCurve,
                          child: const Icon(
                            Icons.keyboard_arrow_down_rounded,
                            size: 20,
                            color: AppColors.black,
                          ),
                        ),
                      ),
                    ],
                  ),

                  // Smoothly expanding detail panel
                  AnimatedSize(
                    duration: _animDuration,
                    curve: _animCurve,
                    alignment: Alignment.topCenter,
                    child: isExpanded
                        ? _ExpandedColisDetails(
                            referenceId: referenceId,
                            statusLabel: statusLabel,
                            fromAddress: fromAddress,
                            toAddress: toAddress,
                            departureDate: departureDate,
                            estimatedDate: estimatedDate,
                            partnerName: partnerName,
                            partnerLogoAsset: partnerLogoAsset,
                            onMessageTap: onMessageTap,
                            onCallTap: onCallTap,
                          )
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ExpandedColisDetails extends StatelessWidget {
  const _ExpandedColisDetails({
    required this.referenceId,
    required this.statusLabel,
    required this.fromAddress,
    required this.toAddress,
    required this.departureDate,
    required this.estimatedDate,
    required this.partnerName,
    this.partnerLogoAsset,
    this.onMessageTap,
    this.onCallTap,
  });

  final String referenceId;
  final String statusLabel;
  final String fromAddress;
  final String toAddress;
  final String departureDate;
  final String estimatedDate;
  final String partnerName;
  final String? partnerLogoAsset;
  final VoidCallback? onMessageTap;
  final VoidCallback? onCallTap;

  @override
  Widget build(BuildContext context) {
    final mutedText = AppColors.grey3.withValues(alpha: 0.58);
    final dividerColor = AppColors.white.withValues(alpha: 0.1);

    return Padding(
      padding: const EdgeInsets.only(top: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Stylized route map preview with status pill
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(
              height: 136,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: _RouteMapPainter(),
                    ),
                  ),
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE07A22),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        statusLabel,
                        style: AppTypography.textBase(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppColors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Centered reference ID
          Text(
            'Référence colis',
            textAlign: TextAlign.center,
            style: AppTypography.textBase(
              fontSize: 16,
              color: mutedText,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            referenceId,
            textAlign: TextAlign.center,
            style: AppTypography.bigTitle(
              fontSize: 14,
              color: AppColors.white,
            ),
          ),
          const SizedBox(height: 14),
          Divider(height: 1, thickness: 1, color: dividerColor),
          const SizedBox(height: 14),

          // From / To addresses
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DetailBlock(
                  label: 'Origine',
                  value: fromAddress,
                  mutedColor: mutedText,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _DetailBlock(
                  label: 'Destination',
                  value: toAddress,
                  mutedColor: mutedText,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Departure / Estimated dates
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _DetailBlock(
                  label: 'Date dépôt Chine',
                  value: departureDate,
                  mutedColor: mutedText,
                ),
              ),
              // const SizedBox(width: 16),
              // Expanded(
              //   child: _DetailBlock(
              //     label: 'Arrivée estimée',
              //     value: estimatedDate,
              //     mutedColor: mutedText,
              //   ),
              // ),
            ],
          ),
          const SizedBox(height: 14),
          Divider(height: 1, thickness: 1, color: dividerColor),
          const SizedBox(height: 12),

          // Partner / Transitaire row
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: partnerLogoAsset != null
                      ? AppColors.white
                      : AppColors.blackGreen,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.greenYellow.withValues(alpha: 0.6),
                  ),
                ),
                clipBehavior: Clip.antiAlias,
                child: partnerLogoAsset != null
                    ? Image.asset(
                        partnerLogoAsset!,
                        fit: BoxFit.cover,
                      )
                    : const Icon(
                        Icons.warehouse_outlined,
                        size: 20,
                        color: AppColors.greenYellow,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Transitaire',
                      style: AppTypography.textBase(
                        fontSize: 14,
                        color: mutedText,
                      ),
                    ),
                    Text(
                      partnerName,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTypography.textBase(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: AppColors.white,
                      ),
                    ),
                  ],
                ),
              ),
              _PartnerActionCircle(
                icon: Icons.chat_bubble_outline_rounded,
                iconColor: AppColors.white,
                onTap: onMessageTap,
              ),
              const SizedBox(width: 8),
              _PartnerActionCircle(
                icon: Icons.phone_in_talk_rounded,
                iconColor: const Color(0xFFE07A22),
                onTap: onCallTap,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _DetailBlock extends StatelessWidget {
  const _DetailBlock({
    required this.label,
    required this.value,
    required this.mutedColor,
  });

  final String label;
  final String value;
  final Color mutedColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTypography.textBase(
            fontSize: 16,
            color: mutedColor,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTypography.textBase(
            fontSize: 14,
            height: 1.4,
            fontWeight: FontWeight.w500,
            color: AppColors.white,
          ),
        ),
      ],
    );
  }
}

class _PartnerActionCircle extends StatelessWidget {
  const _PartnerActionCircle({
    required this.icon,
    required this.iconColor,
    this.onTap,
  });

  final IconData icon;
  final Color iconColor;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: const Color(0xFF1A1A1A),
      shape: const CircleBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: SizedBox(
          width: 38,
          height: 38,
          child: Icon(icon, size: 18, color: iconColor),
        ),
      ),
    );
  }
}

class _RouteMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // Dark map base
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFF1A1F1D),
    );

    // Subtle road grid lines
    final roadPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.06)
      ..strokeWidth = 1.2
      ..style = PaintingStyle.stroke;

    for (var i = 1; i <= 5; i++) {
      final y = size.height * (i / 6);
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y + (i.isEven ? -14 : 12)),
        roadPaint,
      );
    }
    for (var i = 1; i <= 6; i++) {
      final x = size.width * (i / 7);
      canvas.drawLine(
        Offset(x, 0),
        Offset(x + (i.isOdd ? 18 : -16), size.height),
        roadPaint,
      );
    }

    // Completed path segment (muted white)
    final p0 = Offset(size.width * 0.28, size.height * 0.24);
    final p1 = Offset(size.width * 0.23, size.height * 0.62);
    final p2 = Offset(size.width * 0.34, size.height * 0.68);

    final completedPath = Path()
      ..moveTo(p0.dx, p0.dy)
      ..lineTo(p1.dx, p1.dy)
      ..lineTo(p2.dx, p2.dy);

    canvas.drawPath(
      completedPath,
      Paint()
        ..color = Colors.white.withValues(alpha: 0.65)
        ..strokeWidth = 2.2
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    // Active transit path segment (orange)
    final p3 = Offset(size.width * 0.56, size.height * 0.78);
    final p4 = Offset(size.width * 0.64, size.height * 0.62);
    final p5 = Offset(size.width * 0.78, size.height * 0.68);

    final activePath = Path()
      ..moveTo(p2.dx, p2.dy)
      ..lineTo(p3.dx, p3.dy)
      ..lineTo(p4.dx, p4.dy)
      ..lineTo(p5.dx, p5.dy);

    canvas.drawPath(
      activePath,
      Paint()
        ..color = const Color(0xFFE07A22)
        ..strokeWidth = 2.4
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );

    // Start & destination dots
    final dotPaint = Paint()..color = const Color(0xFFE07A22);
    canvas.drawCircle(p0, 3.5, dotPaint);
    canvas.drawCircle(p5, 4.5, dotPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
