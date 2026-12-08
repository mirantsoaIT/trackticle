import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'icon_button.dart';

/// Reusable tracking card with icon, title, top-right action button,
/// bottom values, and a decorative sparkline wave in the lower section.
class ArticleTrackingCard extends StatelessWidget {
  const ArticleTrackingCard({
    super.key,
    this.icon = Icons.inventory_2_outlined,
    this.logoAsset,
    required this.title,
    required this.subtitle,
    required this.bottomLeftLabel,
    required this.bottomLeftValue,
    required this.bottomRightLabel,
    required this.bottomRightValue,
    this.chartPoints = const [0.35, 0.28, 0.48, 0.40, 0.78, 0.55, 0.65, 0.30, 0.42],
    this.onTap,
    this.onActionTap,
    this.backgroundColor = AppColors.grey3,
  });

  final IconData icon;
  final String? logoAsset;
  final String title;
  final String subtitle;
  final String bottomLeftLabel;
  final String bottomLeftValue;
  final String bottomRightLabel;
  final String bottomRightValue;
  final List<double> chartPoints;
  final VoidCallback? onTap;
  final VoidCallback? onActionTap;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(48);

    return Material(
      color: backgroundColor,
      borderRadius: borderRadius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius,
        child: Stack(
          children: [
            Positioned.fill(
              top: 76,
              child: CustomPaint(
                painter: _SparklineAreaPainter(
                  points: chartPoints,
                  fillColor: AppColors.black.withValues(alpha: 0.08),
                  strokeColor: AppColors.black.withValues(alpha: 0.16),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: logoAsset != null
                              ? AppColors.white
                              : AppColors.black,
                          shape: BoxShape.circle,
                        ),
                        clipBehavior: Clip.antiAlias,
                        child: logoAsset != null
                            ? Image.asset(
                                logoAsset!,
                                fit: BoxFit.cover,
                              )
                            : Icon(
                                icon,
                                color: AppColors.white,
                                size: 22,
                              ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              title,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.bigTitle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: AppColors.black,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              subtitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTypography.textBase(
                                fontSize: 13,
                                color: AppColors.black.withValues(alpha: 0.72),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      AppIconButton.arrowTopRight(
                        onTap: onActionTap ?? onTap,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: AppColors.black.withValues(alpha: 0.12),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            bottomLeftLabel,
                            style: AppTypography.textBase(
                              fontSize: 13,
                              color: AppColors.black.withValues(alpha: 0.72),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            bottomLeftValue,
                            style: AppTypography.bigTitle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            bottomRightLabel,
                            style: AppTypography.textBase(
                              fontSize: 13,
                              color: AppColors.black.withValues(alpha: 0.72),
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            bottomRightValue,
                            style: AppTypography.bigTitle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                              color: AppColors.black,
                            ),
                          ),
                        ],
                      ),
                    ],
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

class _SparklineAreaPainter extends CustomPainter {
  const _SparklineAreaPainter({
    required this.points,
    required this.fillColor,
    required this.strokeColor,
  });

  final List<double> points;
  final Color fillColor;
  final Color strokeColor;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;

    final linePath = Path();
    final stepX = size.width / (points.length - 1);

    for (var i = 0; i < points.length; i++) {
      final x = i * stepX;
      final clamped = points[i].clamp(0.0, 1.0);
      final y = size.height - (clamped * size.height * 0.85);
      if (i == 0) {
        linePath.moveTo(x, y);
      } else {
        linePath.lineTo(x, y);
      }
    }

    final fillPath = Path.from(linePath)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    canvas.drawPath(
      fillPath,
      Paint()
        ..color = fillColor
        ..style = PaintingStyle.fill,
    );

    canvas.drawPath(
      linePath,
      Paint()
        ..color = strokeColor
        ..strokeWidth = 1.5
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(covariant _SparklineAreaPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.fillColor != fillColor ||
        oldDelegate.strokeColor != strokeColor;
  }
}

