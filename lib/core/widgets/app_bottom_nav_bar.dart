import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../theme/app_typography.dart';

/// Data model for an item in [AppBottomNavBar].
class AppNavItem {
  const AppNavItem({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;
}

/// Floating pill bottom navigation bar with smooth horizontal sliding
/// transition between tabs.
class AppBottomNavBar extends StatelessWidget {
  const AppBottomNavBar({
    super.key,
    required this.items,
    required this.currentIndex,
    required this.onTap,
    this.maxWidth = 334,
    this.duration = const Duration(milliseconds: 340),
    this.curve = Curves.easeOutCubic,
  });

  final List<AppNavItem> items;
  final int currentIndex;
  final ValueChanged<int> onTap;
  final double maxWidth;
  final Duration duration;
  final Curve curve;

  static const double _itemHeight = 62;
  static const double _inactiveSize = 62;
  static const double _gap = 4;
  static const double _outerPadding = 8;

  @override
  Widget build(BuildContext context) {
    return Center(
      heightFactor: 1,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Container(
          padding: const EdgeInsets.all(_outerPadding),
          decoration: BoxDecoration(
            color: const Color(0xFF0E120A),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.white.withValues(alpha: 0.08),
            ),
          ),
          child: SizedBox(
            height: _itemHeight,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final count = items.length;
                if (count == 0) return const SizedBox.shrink();

                final totalWidth = constraints.maxWidth;
                final inactiveTotal = (count - 1) * (_inactiveSize + _gap);
                final activeWidth = (totalWidth - inactiveTotal)
                    .clamp(_inactiveSize, totalWidth);

                return Stack(
                  children: [
                    for (var i = 0; i < count; i++)
                      _SlidingNavPillItem(
                        item: items[i],
                        isActive: i == currentIndex,
                        left: i <= currentIndex
                            ? i * (_inactiveSize + _gap)
                            : (i - 1) * (_inactiveSize + _gap) +
                                activeWidth +
                                _gap,
                        width: i == currentIndex ? activeWidth : _inactiveSize,
                        height: _itemHeight,
                        duration: duration,
                        curve: curve,
                        onTap: () => onTap(i),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _SlidingNavPillItem extends StatelessWidget {
  const _SlidingNavPillItem({
    required this.item,
    required this.isActive,
    required this.left,
    required this.width,
    required this.height,
    required this.duration,
    required this.curve,
    required this.onTap,
  });

  final AppNavItem item;
  final bool isActive;
  final double left;
  final double width;
  final double height;
  final Duration duration;
  final Curve curve;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AnimatedPositioned(
      duration: duration,
      curve: curve,
      left: left,
      top: 0,
      width: width,
      height: height,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(999),
          child: AnimatedContainer(
            duration: duration,
            curve: curve,
            decoration: BoxDecoration(
              color: const Color(0xFF1A1F15),
              borderRadius: BorderRadius.circular(999),
            ),
            padding: const EdgeInsets.all(8),
            child: LayoutBuilder(
              builder: (context, itemConstraints) {
                final showLabel = isActive && itemConstraints.maxWidth >= 88;
                return Row(
                  mainAxisAlignment: isActive
                      ? MainAxisAlignment.start
                      : MainAxisAlignment.center,
                  children: [
                    AnimatedContainer(
                      duration: duration,
                      curve: curve,
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: isActive
                            ? AppColors.greenYellow
                            : Colors.transparent,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        item.icon,
                        size: 21,
                        color: isActive
                            ? AppColors.black
                            : AppColors.grey3.withValues(alpha: 0.55),
                      ),
                    ),
                    if (showLabel) ...[
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.textBase(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: AppColors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

