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
}

/// Detail page opened when tapping a tracking card on HomePage.
/// Displays only the parcels for [transitaireName], with a back button
/// at top-left, search bar, and no bottom navigation bar.
class ColisPage extends StatefulWidget {
  const ColisPage({
    super.key,
    required this.transitaireName,
    required this.items,
  });

  final String transitaireName;
  final List<ColisEntry> items;

  @override
  State<ColisPage> createState() => _ColisPageState();
}

class _ColisPageState extends State<ColisPage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  String? _expandedId;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ColisEntry> get _filteredItems {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return widget.items;

    return widget.items
        .where(
          (item) =>
              item.title.toLowerCase().contains(query) ||
              item.subtitle.toLowerCase().contains(query) ||
              item.referenceId.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

    return Scaffold(
      backgroundColor: AppColors.blackGreen,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            // Header bar with top-left back button
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
              child: Row(
                children: [
                  AppIconButton.back(
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          widget.transitaireName.toUpperCase(),
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTypography.bigTitle(
                            fontSize: 15,
                            color: AppColors.white,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '${items.length} colis',
                          style: AppTypography.textBase(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: AppColors.greenYellow,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: AppColors.grey2,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.white.withValues(alpha: 0.12),
                      ),
                    ),
                    child: const Icon(
                      Icons.tune_rounded,
                      size: 18,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
            ),

            // Search bar below header
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 2, 16, 12),
              child: AppInput.searchBar(
                controller: _searchController,
                hintText: 'Rechercher un colis ou une référence...',
                showClear: _searchQuery.isNotEmpty,
                onClear: () => setState(() => _searchQuery = ''),
                onChanged: (value) => setState(() => _searchQuery = value),
              ),
            ),

            // Scrollable parcels list for this transitaire
            Expanded(
              child: items.isEmpty
                  ? Center(
                      child: Text(
                        'Aucun colis trouvé',
                        style: AppTypography.textBase(
                          fontSize: 14,
                          color: AppColors.grey3.withValues(alpha: 0.5),
                        ),
                      ),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                      itemCount: items.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (context, index) {
                        final item = items[index];
                        return ColisItemCard(
                          icon: item.icon,
                          title: item.title,
                          subtitle: item.subtitle,
                          referenceId: item.referenceId,
                          statusLabel: item.statusLabel,
                          fromAddress: item.fromAddress,
                          toAddress: item.toAddress,
                          departureDate: item.departureDate,
                          estimatedDate: item.estimatedDate,
                          partnerName: item.partnerName,
                          isExpanded: item.id == _expandedId,
                          onTap: () => setState(() {
                            _expandedId =
                                _expandedId == item.id ? null : item.id;
                          }),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
