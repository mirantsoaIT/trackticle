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
              padding: const EdgeInsets.all(18),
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
                            fontSize: 14,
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
    required this.fromAddress,
    required this.toAddress,
    required this.departureDate,
    required this.estimatedDate,
    required this.partnerName,
    this.partnerLogoAsset,
    this.onMessageTap,
    this.onCallTap,
  });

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
