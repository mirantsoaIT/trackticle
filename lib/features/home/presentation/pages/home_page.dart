import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_typography.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../colis/presentation/pages/colis_page.dart';

class _TransitaireSummary {
  const _TransitaireSummary({
    required this.icon,
    required this.logoAsset,
    required this.name,
    required this.location,
    required this.unrecoveredCount,
    required this.departureDate,
    required this.imageAsset,
    required this.chartPoints,
    required this.colis,
  });

  final IconData icon;
  final String logoAsset;
  final String name;
  final String location;
  final String unrecoveredCount;
  final String departureDate;
  final String imageAsset;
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
      logoAsset: 'assets/images/logo-cmada.png',
      name: 'COM MADA',
      location: 'Ampefiloha, Tana',
      unrecoveredCount: '60',
      departureDate: '20 Nov. 2026',
      imageAsset: 'assets/images/commada.jpeg',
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
          backgroundImageAsset: 'assets/images/bag.png',
        ),
        ColisEntry(
          id: 'col-2',
          icon: Icons.inventory_2_outlined,
          title: 'Accessoires Téléphone',
          subtitle: 'COL-8422 • 25 pièces',
          referenceId: 'COL-8422',
          statusLabel: 'À récupérer',
          fromAddress: 'Shenzhen Cargo\nDistrict Baoan,\nChine',
          toAddress: 'Entrepôt COMMADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '02 Déc. 2026',
          partnerName: 'COMMADA',
          backgroundImageAsset: 'assets/images/trotin.jpg',
        ),
        ColisEntry(
          id: 'col-3',
          icon: Icons.checkroom_outlined,
          title: 'Lot Textile & Chaussures',
          subtitle: 'COL-8423 • 18 pièces',
          referenceId: 'COL-8423',
          statusLabel: 'En transit',
          fromAddress: 'Yiwu Warehouse\nZhejiang,\nChine',
          toAddress: 'Entrepôt COMMADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '06 Déc. 2026',
          partnerName: 'COMMADA',
          backgroundImageAsset: 'assets/images/bag.png',
        ),
        ColisEntry(
          id: 'col-4',
          icon: Icons.headphones_outlined,
          title: 'Audio & Câbles USB',
          subtitle: 'COL-8424 • 5 pièces',
          referenceId: 'COL-8424',
          statusLabel: 'En attente',
          fromAddress: 'Shenzhen Cargo\nDistrict Baoan,\nChine',
          toAddress: 'Entrepôt COMMADA\nAmpefiloha,\nAntananarivo',
          departureDate: '20 Nov. 2026',
          estimatedDate: '08 Déc. 2026',
          partnerName: 'COMMADA',
          backgroundImageAsset: 'assets/images/trotin.jpg',
        ),
      ],
    ),
    _TransitaireSummary(
      icon: Icons.warehouse_outlined,
      logoAsset: 'assets/images/logo-bcargo.png',
      name: 'BRIDGE CARGO',
      location: 'Ambodivona, Tana',
      unrecoveredCount: '10',
      departureDate: '20 Nov. 2026',
      imageAsset: 'assets/images/bridgecargo.jpeg',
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
          backgroundImageAsset: 'assets/images/trotin.jpg',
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
          backgroundImageAsset: 'assets/images/bag.png',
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
          backgroundImageAsset: 'assets/images/trotin.jpg',
        ),
      ],
    ),
    _TransitaireSummary(
      icon: Icons.local_shipping_outlined,
      logoAsset: 'assets/images/logo-Tpacking.png',
      name: 'TRUST PACKING',
      location: 'Ankorondrano, Tana',
      unrecoveredCount: '35',
      departureDate: '22 Nov. 2026',
      imageAsset: 'assets/images/trustpacking.jpeg',
      chartPoints: [0.25, 0.50, 0.38, 0.72, 0.45, 0.64, 0.55, 0.80, 0.48],
      colis: [
        ColisEntry(
          id: 'col-8',
          icon: Icons.shopping_bag_outlined,
          title: 'Sacs & Maroquinerie',
          subtitle: 'TP-5101 • 15 pièces',
          referenceId: 'TP-5101',
          statusLabel: 'À récupérer',
          fromAddress: 'Guangzhou Market\nBaiyun District,\nChine',
          toAddress: 'Trust Packing Entrepôt\nAnkorondrano,\nAntananarivo',
          departureDate: '22 Nov. 2026',
          estimatedDate: '05 Déc. 2026',
          partnerName: 'TRUST PACKING',
          backgroundImageAsset: 'assets/images/bag.png',
        ),
        ColisEntry(
          id: 'col-9',
          icon: Icons.electric_scooter_outlined,
          title: 'Trottinettes & Pièces',
          subtitle: 'TP-5102 • 12 pièces',
          referenceId: 'TP-5102',
          statusLabel: 'En transit',
          fromAddress: 'Yongkang Hub\nZhejiang,\nChine',
          toAddress: 'Trust Packing Entrepôt\nAnkorondrano,\nAntananarivo',
          departureDate: '22 Nov. 2026',
          estimatedDate: '09 Déc. 2026',
          partnerName: 'TRUST PACKING',
          backgroundImageAsset: 'assets/images/trotin.jpg',
        ),
        ColisEntry(
          id: 'col-10',
          icon: Icons.watch_outlined,
          title: 'Montres & Accessoires',
          subtitle: 'TP-5103 • 8 pièces',
          referenceId: 'TP-5103',
          statusLabel: 'En attente',
          fromAddress: 'Shenzhen Logistics\nNanshan,\nChine',
          toAddress: 'Trust Packing Entrepôt\nAnkorondrano,\nAntananarivo',
          departureDate: '22 Nov. 2026',
          estimatedDate: '10 Déc. 2026',
          partnerName: 'TRUST PACKING',
          backgroundImageAsset: 'assets/images/bag.png',
        ),
      ],
    ),
    _TransitaireSummary(
      icon: Icons.flight_takeoff_outlined,
      logoAsset: 'assets/images/logo-zipgo.png',
      name: 'ZIPGO',
      location: 'Analakely, Tana',
      unrecoveredCount: '25',
      departureDate: '24 Nov. 2026',
      imageAsset: 'assets/images/zipgo.jpeg',
      chartPoints: [0.35, 0.28, 0.60, 0.42, 0.68, 0.50, 0.74, 0.58, 0.65],
      colis: [
        ColisEntry(
          id: 'col-11',
          icon: Icons.laptop_mac_outlined,
          title: 'Matériel Informatique',
          subtitle: 'ZG-7201 • 10 cartons',
          referenceId: 'ZG-7201',
          statusLabel: 'À récupérer',
          fromAddress: 'Shenzhen Air Cargo\nBaoan Terminal,\nChine',
          toAddress: 'ZipGo Point Relais\nAnalakely,\nAntananarivo',
          departureDate: '24 Nov. 2026',
          estimatedDate: '04 Déc. 2026',
          partnerName: 'ZIPGO',
          backgroundImageAsset: 'assets/images/bag.png',
        ),
        ColisEntry(
          id: 'col-12',
          icon: Icons.pedal_bike_outlined,
          title: 'Mobilité Urbaine',
          subtitle: 'ZG-7202 • 15 pièces',
          referenceId: 'ZG-7202',
          statusLabel: 'En transit',
          fromAddress: 'Ningbo Freight\nZhejiang,\nChine',
          toAddress: 'ZipGo Point Relais\nAnalakely,\nAntananarivo',
          departureDate: '24 Nov. 2026',
          estimatedDate: '08 Déc. 2026',
          partnerName: 'ZIPGO',
          backgroundImageAsset: 'assets/images/trotin.jpg',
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
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 200),
        reverseTransitionDuration: const Duration(milliseconds: 150),
        pageBuilder: (context, animation, secondaryAnimation) => ColisPage(
          transitaireName: transitaire.name,
          items: transitaire.colis,
          transitaireImageAsset: transitaire.imageAsset,
          transitaireLogoAsset: transitaire.logoAsset,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final offsetAnimation = Tween<Offset>(
            begin: const Offset(1, 0),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
          );
          return SlideTransition(
            position: offsetAnimation,
            child: child,
          );
        },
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
              // Fixed top gauge & search bar
              SafeArea(
                bottom: false,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Dual-arc animated gauge for 130 / 350 unrecovered articles
                    const Padding(
                      padding: EdgeInsets.only(top: 14, bottom: 6),
                      child: Center(
                        child: ArticleGauge(
                          value: 130,
                          maxValue: 350,
                          subtitle: 'Articles non récupérés',
                        ),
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
                              FadeUpItem(
                                key: ValueKey(visibleTransitaires[i].name),
                                index: i,
                                bottomInset: 92,
                                child: ArticleTrackingCard(
                                  icon: visibleTransitaires[i].icon,
                                  logoAsset: visibleTransitaires[i].logoAsset,
                                  title: visibleTransitaires[i].name,
                                  subtitle: visibleTransitaires[i].location,
                                  bottomLeftLabel: 'Colis non récupérés',
                                  bottomLeftValue:
                                      visibleTransitaires[i].unrecoveredCount,
                                  bottomRightLabel: 'Départ chine, à partir du',
                                  bottomRightValue:
                                      visibleTransitaires[i].departureDate,
                                  chartPoints:
                                      visibleTransitaires[i].chartPoints,
                                  onTap: () => _openTransitaireColis(
                                    visibleTransitaires[i],
                                  ),
                                ),
                              ),
                            ],
                            // if (visibleTransitaires.length <= 2) ...[
                            //   const SizedBox(height: 65),
                            //   Center(
                            //     child: Text(
                            //       'Il ne reste que deux transitaires\nqui stockent encore vos colis.',
                            //       textAlign: TextAlign.center,
                            //       style: AppTypography.bigTitle(
                            //         fontSize: 18,
                            //         fontWeight: FontWeight.w500,
                            //         color:
                            //             AppColors.grey3.withValues(alpha: 0.35),
                            //       ),
                            //     ),
                            //   ),
                            // ],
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
