import 'dart:ui';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';

/// Parcel item data for a specific forwarder ([transitaireName]).
class ColisEntry {
  const ColisEntry({
    required this.id,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.referenceId,
    required this.statusLabel,
    required this.fromAddress,
    required this.toAddress,
    required this.departureDate,
    required this.estimatedDate,
    required this.partnerName,
    this.backgroundImageAsset,
  });

  final String id;
  final IconData icon;
  final String title;
  final String subtitle;
  final String referenceId;
  final String statusLabel;
  final String fromAddress;
  final String toAddress;
  final String departureDate;
  final String estimatedDate;
  final String partnerName;
  final String? backgroundImageAsset;
}

/// Detail page opened when tapping a tracking card on HomePage.
/// Features a white upper section with centered forwarder info and a dark
/// expandable bottom envelope containing a fixed search bar, scrollable
/// parcel cards, and a "Récupérés" action button.
class ColisPage extends StatefulWidget {
  const ColisPage({
    super.key,
    required this.transitaireName,
    required this.items,
    this.transitaireImageAsset,
    this.transitaireLogoAsset,
  });

  final String transitaireName;
  final List<ColisEntry> items;
  final String? transitaireImageAsset;
  final String? transitaireLogoAsset;

  @override
  State<ColisPage> createState() => _ColisPageState();
}

class _ColisPageState extends State<ColisPage> {
  final TextEditingController _searchController = TextEditingController();
  final ValueNotifier<double?> _sheetExtentNotifier = ValueNotifier<double?>(
    null,
  );
  String _searchQuery = '';
  String? _expandedId;

  @override
  void dispose() {
    _searchController.dispose();
    _sheetExtentNotifier.dispose();
    super.dispose();
  }

  List<ColisEntry> get _filteredItems {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return widget.items;

    return widget.items
        .where(
          (item) =>
              item.title.toLowerCase().contains(query) ||
              item.referenceId.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Scaffold(
      backgroundColor: const Color(0xFF2C3930),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final upperMaxHeight = constraints.maxHeight * 0.32;
              const collapsedUpperHeight = 76.0;
              const gap = 12.0;
              final initialSize =
                  ((constraints.maxHeight - upperMaxHeight - gap) /
                          constraints.maxHeight)
                      .clamp(0.50, 0.90);
              final maxSize =
                  ((constraints.maxHeight - collapsedUpperHeight - gap) /
                          constraints.maxHeight)
                      .clamp(initialSize, 0.96);

              return Stack(
                children: [
                  // Upper rounded envelope that shrinks down to the back-button row on scroll
                  ValueListenableBuilder<double?>(
                    valueListenable: _sheetExtentNotifier,
                    builder: (context, extent, _) {
                      final currentExtent = extent ?? initialSize;
                      final currentUpperHeight =
                          (constraints.maxHeight * (1.0 - currentExtent) - gap)
                              .clamp(collapsedUpperHeight, upperMaxHeight);
                      final collapseProgress = upperMaxHeight >
                              collapsedUpperHeight
                          ? ((upperMaxHeight - currentUpperHeight) /
                                  (upperMaxHeight - collapsedUpperHeight))
                              .clamp(0.0, 1.0)
                          : 1.0;
                      final cardOpacity =
                          (1.0 - collapseProgress * 2.2).clamp(0.0, 1.0);

                      return Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        height: currentUpperHeight,
                        child: Container(
                          decoration: BoxDecoration(
                            color: AppColors.blackGreen,
                            borderRadius: BorderRadius.circular(36),
                          ),
                          clipBehavior: Clip.antiAlias,
                          child: Stack(
                            fit: StackFit.expand,
                            children: [
                              if (widget.transitaireImageAsset != null)
                                Image.asset(
                                  widget.transitaireImageAsset!,
                                  fit: BoxFit.cover,
                                ),
                              DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      AppColors.black.withValues(alpha: 0.28),
                                      AppColors.black.withValues(alpha: 0.44),
                                    ],
                                  ),
                                ),
                              ),
                              // Pinned top row (back button + filter icon)
                              Positioned(
                                top: 16,
                                left: 16,
                                right: 16,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppIconButton.back(
                                      onTap: () => Navigator.of(context).pop(),
                                    ),
                                    Container(
                                      width: 44,
                                      height: 44,
                                      decoration: BoxDecoration(
                                        color: AppColors.surface,
                                        shape: BoxShape.circle,
                                        border:
                                            Border.all(color: AppColors.border),
                                      ),
                                      child: const Icon(
                                        Icons.tune_rounded,
                                        size: 18,
                                        color: AppColors.black,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Glassmorphism card fades out smoothly as upper envelope shrinks
                              if (cardOpacity > 0.01)
                                Positioned(
                                  top: 72,
                                  left: 28,
                                  right: 28,
                                  bottom: 16,
                                  child: Center(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Opacity(
                                        opacity: cardOpacity,
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(24),
                                          child: BackdropFilter(
                                            filter: ImageFilter.blur(
                                              sigmaX: 14,
                                              sigmaY: 14,
                                            ),
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                horizontal: 28,
                                                vertical: 16,
                                              ),
                                              decoration: BoxDecoration(
                                                color: AppColors.black
                                                    .withValues(alpha: 0.45),
                                                borderRadius:
                                                    BorderRadius.circular(24),
                                                border: Border.all(
                                                  color: AppColors.white
                                                      .withValues(alpha: 0.22),
                                                  width: 1.2,
                                                ),
                                              ),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Text(
                                                    widget.transitaireName
                                                        .toUpperCase(),
                                                    textAlign: TextAlign.center,
                                                    maxLines: 1,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style:
                                                        AppTypography.bigTitle(
                                                      fontSize: 24,
                                                      color: AppColors.white,
                                                      letterSpacing: 0.8,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 6),
                                                  Text(
                                                    '${items.length} colis',
                                                    style:
                                                        AppTypography.textBase(
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color:
                                                          AppColors.greenYellow,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),

                  // Expandable dark bottom envelope (constant 12px gap below upper envelope)
                  NotificationListener<DraggableScrollableNotification>(
                    onNotification: (notification) {
                      _sheetExtentNotifier.value = notification.extent;
                      return false;
                    },
                    child: DraggableScrollableSheet(
                      initialChildSize: initialSize,
                      minChildSize: initialSize,
                      maxChildSize: maxSize,
                      snap: true,
                      builder: (context, scrollController) {
                  return Container(
                    decoration: BoxDecoration(
                      color: AppColors.blackGreen,
                      borderRadius: BorderRadius.circular(36),
                    ),
                    child: Column(
                      children: [
                        // Drag handle
                        Padding(
                          padding: const EdgeInsets.only(top: 12, bottom: 10),
                          child: Container(
                            width: 44,
                            height: 4,
                            decoration: BoxDecoration(
                              color: AppColors.white.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(999),
                            ),
                          ),
                        ),

                        // Fixed search bar inside the bottom envelope
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                          child: AppInput.searchBar(
                            controller: _searchController,
                            hintText: 'Rechercher un colis ou une référence...',
                            showClear: _searchQuery.isNotEmpty,
                            onClear: () => setState(() => _searchQuery = ''),
                            onChanged: (value) =>
                                setState(() => _searchQuery = value),
                          ),
                        ),

                        // Scrollable parcel cards (drives envelope expansion)
                        Expanded(
                          child: items.isEmpty
                              ? ListView(
                                  controller: scrollController,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 48,
                                  ),
                                  children: [
                                    Center(
                                      child: Text(
                                        'Aucun colis trouvé',
                                        style: AppTypography.textBase(
                                          fontSize: 14,
                                          color: AppColors.grey3
                                              .withValues(alpha: 0.5),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : ListView.separated(
                                  controller: scrollController,
                                  padding: const EdgeInsets.fromLTRB(
                                    16,
                                    4,
                                    16,
                                    16,
                                  ),
                                  itemCount: items.length,
                                  separatorBuilder: (_, _) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    final item = items[index];
                                    return FadeUpItem(
                                      key: ValueKey(item.id),
                                      index: index,
                                      child: ColisItemCard(
                                        title: item.referenceId,
                                        referenceId: item.referenceId,
                                        statusLabel: item.statusLabel,
                                        fromAddress: item.fromAddress,
                                        toAddress: item.toAddress,
                                        departureDate: item.departureDate,
                                        estimatedDate: item.estimatedDate,
                                        partnerName: item.partnerName,
                                        partnerLogoAsset:
                                            widget.transitaireLogoAsset,
                                        backgroundImageAsset:
                                            item.backgroundImageAsset,
                                        isExpanded: item.id == _expandedId,
                                        onTap: () => setState(() {
                                          _expandedId = _expandedId == item.id
                                              ? null
                                              : item.id;
                                        }),
                                      ),
                                    );
                                  },
                                ),
                        ),

                        // Bottom "Récupérés" button (taller, without side icons)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 18),
                          child: SizedBox(
                            width: double.infinity,
                            height: 58,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.greenYellow,
                                foregroundColor: AppColors.black,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                              child: Text(
                                'Récupérés',
                                style: AppTypography.textBase(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.black,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
