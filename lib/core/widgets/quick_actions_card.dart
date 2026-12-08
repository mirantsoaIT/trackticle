import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';
import 'circle_icon_button.dart';

/// Data model for a single quick-action item inside [QuickActionsCard].
class QuickActionItem {
  const QuickActionItem({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;
}

/// Rounded yellow card displaying horizontal quick actions with dividers.
class QuickActionsCard extends StatelessWidget {
  const QuickActionsCard({
    super.key,
    required this.items,
    this.backgroundColor = AppColors.greenYellow,
  });

  final List<QuickActionItem> items;
  final Color backgroundColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(32),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++) ...[
              if (i > 0)
                VerticalDivider(
                  color: AppColors.black.withValues(alpha: 0.14),
                  thickness: 1,
                  indent: 6,
                  endIndent: 6,
                ),
              Expanded(
                child: InkWell(
                  onTap: items[i].onTap,
                  borderRadius: BorderRadius.circular(16),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleIconButton(
                          icon: items[i].icon,
                          onTap: items[i].onTap,
                          size: 42,
                          iconSize: 20,
                          backgroundColor: AppColors.white,
                          iconColor: AppColors.black,
                          borderColor: null,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          items[i].label,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.textBase(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

