import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../colis/presentation/pages/colis_page.dart';

class _TransitaireSummary {
  const _TransitaireSummary({
    required this.icon,
    required this.name,
    required this.location,
    required this.unrecoveredCount,
    required this.departureDate,
    required this.chartPoints,
    required this.colis,
  });

  final IconData icon;
  final String name;
  final String location;
  final String unrecoveredCount;
  final String departureDate;
  final List<double> chartPoints;
  final List<ColisEntry> colis;
}

/// Home page reproducing the tracking dashboard layout with Trackticle's
/// blackGreen background, greenYellow summary card, search bar,
/// grey3 tracking cards, and floating sliding bottom navigation bar.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _currentIndex = 0;

  static const List<AppNavItem> _navItems = [
    AppNavItem(icon: Icons.home_rounded, label: 'Accueil'),
    AppNavItem(icon: Icons.local_shipping_rounded, label: 'Transit'),
    AppNavItem(icon: Icons.person_rounded, label: 'Profil'),
  ];

  static const List<_TransitaireSummary> _transitaires = [
    _TransitaireSummary(
      icon: Icons.inventory_2_outlined,
      name: 'COM MADA',
      location: 'Ampefiloha, Tana',
      unrecoveredCount: '60',
      departureDate: '20 Nov. 2026',
      chartPoints: [0.30, 0.22, 0.45, 0.38, 0.82, 0.52, 0.68, 0.28, 0.40],
      colis: [
        ColisEntry(
          id: 'col-1',
          icon: Icons.devices_outlined,
          title: 'Cartons Électronique',
          subtitle: 'COL-8421 • 12 pièces',
          referenceId: 'COL-8421',
          statusLabel: 'En transit',
          fromAddress: 'Guangzhou Hub\nZone Industrielle B,\nChine',
          toAddress: 'Entrepôt COM MADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '04 Déc. 2026',
          partnerName: 'COM MADA',
        ),
        ColisEntry(
          id: 'col-2',
          icon: Icons.inventory_2_outlined,
          title: 'Accessoires Téléphone',
          subtitle: 'COL-8422 • 25 pièces',
          referenceId: 'COL-8422',
          statusLabel: 'À récupérer',
          fromAddress: 'Shenzhen Cargo\nDistrict Baoan,\nChine',
          toAddress: 'Entrepôt COM MADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '02 Déc. 2026',
          partnerName: 'COM MADA',
        ),
        ColisEntry(
          id: 'col-3',
          icon: Icons.checkroom_outlined,
          title: 'Lot Textile & Chaussures',
          subtitle: 'COL-8423 • 18 pièces',
          referenceId: 'COL-8423',
          statusLabel: 'En transit',
          fromAddress: 'Yiwu Warehouse\nZhejiang,\nChine',
          toAddress: 'Entrepôt COM MADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '06 Déc. 2026',
          partnerName: 'COM MADA',
        ),
        ColisEntry(
          id: 'col-4',
          icon: Icons.headphones_outlined,
          title: 'Audio & Câbles USB',
          subtitle: 'COL-8424 • 5 pièces',
          referenceId: 'COL-8424',
          statusLabel: 'En attente',
          fromAddress: 'Shenzhen Cargo\nDistrict Baoan,\nChine',
          toAddress: 'Entrepôt COM MADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '08 Déc. 2026',
          partnerName: 'COM MADA',
        ),
      ],
    ),
    _TransitaireSummary(
      icon: Icons.warehouse_outlined,
      name: 'BRIDGE CARGO',
      location: 'Ambodivona, Tana',
      unrecoveredCount: '10',
      departureDate: '20 Nov. 2026',
      chartPoints: [0.20, 0.40, 0.32, 0.58, 0.48, 0.76, 0.44, 0.62, 0.35],
      colis: [
        ColisEntry(
          id: 'col-5',
          icon: Icons.home_repair_service_outlined,
          title: 'Outillage & Quincaillerie',
          subtitle: 'LOT-3091 • 4 cartons',
          referenceId: 'LOT-3091',
          statusLabel: 'En transit',
          fromAddress: 'Foshan Logistics\nGuangdong,\nChine',
          toAddress: 'Bridge Cargo Hub\nAmbodivona,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '05 Déc. 2026',
          partnerName: 'BRIDGE CARGO',
        ),
        ColisEntry(
          id: 'col-6',
          icon: Icons.kitchen_outlined,
          title: 'Petit Électroménager',
          subtitle: 'LOT-3092 • 3 cartons',
          referenceId: 'LOT-3092',
          statusLabel: 'À récupérer',
          fromAddress: 'Guangzhou Hub\nZone Industrielle A,\nChine',
          toAddress: 'Bridge Cargo Hub\nAmbodivona,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '03 Déc. 2026',
          partnerName: 'BRIDGE CARGO',
        ),
        ColisEntry(
          id: 'col-7',
          icon: Icons.lightbulb_outline,
          title: 'Éclairage LED',
          subtitle: 'LOT-3093 • 3 cartons',
          referenceId: 'LOT-3093',
          statusLabel: 'En transit',
          fromAddress: 'Zhongshan Park\nGuangdong,\nChine',
          toAddress: 'Bridge Cargo Hub\nAmbodivona,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '07 Déc. 2026',
          partnerName: 'BRIDGE CARGO',
        ),
      ],
    ),
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<_TransitaireSummary> get _filteredTransitaires {
    final query = _searchQuery.trim().toLowerCase();
    if (query.isEmpty) return _transitaires;

    return _transitaires
        .where(
          (t) =>
              t.name.toLowerCase().contains(query) ||
              t.location.toLowerCase().contains(query),
        )
        .toList();
  }

  void _openTransitaireColis(_TransitaireSummary transitaire) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ColisPage(
          transitaireName: transitaire.name,
          items: transitaire.colis,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final visibleTransitaires = _filteredTransitaires;

    return Scaffold(
      backgroundColor: AppColors.blackGreen,
      extendBody: true,
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
          child: AppBottomNavBar(
            items: _navItems,
            currentIndex: _currentIndex,
            onTap: (index) => setState(() => _currentIndex = index),
          ),
        ),
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fixed top greeting, summary card & search bar
              SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 14, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hi !,',
                            style: AppTypography.bigTitle(
                              fontSize: 26,
                              color: AppColors.white,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Ne perd aucun article lors\nde la récupération chez ton transitaire.',
                            style: AppTypography.textBase(
                              fontSize: 14,
                              height: 1.4,
                              color: AppColors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Green-yellow card wrapping 130 Articles summary
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                      padding: const EdgeInsets.fromLTRB(18, 20, 18, 20),
                      decoration: BoxDecoration(
                        color: AppColors.greenYellow,
                        borderRadius: BorderRadius.circular(48),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: AppColors.surface,
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColors.border),
                            ),
                            child: const Icon(
                              Icons.inventory_2_outlined,
                              color: AppColors.black,
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '130 Articles',
                                  style: AppTypography.bigTitle(
                                    fontSize: 22,
                                    color: AppColors.black,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  'Non récupérés',
                                  style: AppTypography.textBase(
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                    color: AppColors.error,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Search bar below "130 Articles" card
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                      child: AppInput.searchBar(
                        controller: _searchController,
                        hintText: 'Rechercher un transitaire...',
                        showClear: _searchQuery.isNotEmpty,
                        onClear: () => setState(() => _searchQuery = ''),
                        onChanged: (value) =>
                            setState(() => _searchQuery = value),
                      ),
                    ),
                  ],
                ),
              ),

              // Fixed section title
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 22, 20, 18),
                child: Text(
                  'Vos transitaires avec vos colis',
                  style: AppTypography.bigTitle(
                    fontSize: 18,
                    color: AppColors.white,
                  ),
                ),
              ),

              // Scrollable tracking cards section
              Expanded(
                child: visibleTransitaires.isEmpty
                    ? Center(
                        child: Text(
                          'Aucun transitaire trouvé',
                          style: AppTypography.textBase(
                            fontSize: 14,
                            color: AppColors.grey3.withValues(alpha: 0.5),
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(20, 0, 20, 116),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            for (var i = 0;
                                i < visibleTransitaires.length;
                                i++) ...[
                              if (i > 0) const SizedBox(height: 20),
                              ArticleTrackingCard(
                                icon: visibleTransitaires[i].icon,
                                title: visibleTransitaires[i].name,
                                subtitle: visibleTransitaires[i].location,
                                bottomLeftLabel: 'Colis non récupérés',
                                bottomLeftValue:
                                    visibleTransitaires[i].unrecoveredCount,
                                bottomRightLabel: 'Départ chine, à partir du',
                                bottomRightValue:
                                    visibleTransitaires[i].departureDate,
                                chartPoints: visibleTransitaires[i].chartPoints,
                                onTap: () => _openTransitaireColis(
                                  visibleTransitaires[i],
                                ),
                              ),
                            ],
                            if (visibleTransitaires.length <= 2) ...[
                              const SizedBox(height: 65),
                              Center(
                                child: Text(
                                  'Il ne reste que deux transitaires\nqui stockent encore vos colis.',
                                  textAlign: TextAlign.center,
                                  style: AppTypography.bigTitle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w500,
                                    color:
                                        AppColors.grey3.withValues(alpha: 0.35),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
              ),
            ],
          ),
          _PlaceholderTabView(
            icon: Icons.local_shipping_rounded,
            title: 'Transit',
          ),
          _PlaceholderTabView(
            icon: Icons.person_rounded,
            title: 'Profil',
          ),
        ],
      ),
    );
  }
}

class _PlaceholderTabView extends StatelessWidget {
  const _PlaceholderTabView({
    required this.icon,
    required this.title,
  });

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                color: AppColors.greenYellow,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 30, color: AppColors.black),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: AppTypography.bigTitle(
                fontSize: 22,
                color: AppColors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
