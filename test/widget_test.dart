import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trackticle/app.dart';
import 'package:trackticle/core/widgets/widgets.dart';

void main() {
  testWidgets(
      'Trackticle HomePage opens transitaire colis page without bottom nav',
      (tester) async {
    await tester.pumpWidget(const TrackticleApp());

    expect(find.text('130 Articles'), findsOneWidget);
    expect(find.text('Vos transitaires avec vos colis'), findsOneWidget);
    expect(find.byType(AppInput), findsOneWidget);
    expect(find.byType(ArticleTrackingCard), findsNWidgets(2));
    expect(find.byType(AppBottomNavBar), findsOneWidget);

    // Nav bar has 3 tabs (Accueil, Transit, Profil) - no Colis tab
    final navBar = tester.widget<AppBottomNavBar>(find.byType(AppBottomNavBar));
    expect(navBar.items.length, 3);
    expect(navBar.items.any((item) => item.label == 'Colis'), isFalse);

    // Tap on COM MADA tracking card -> opens ColisPage without bottom nav
    await tester.tap(find.text('COM MADA'));
    await tester.pumpAndSettle();

    expect(find.text('COM MADA'), findsOneWidget);
    expect(find.byType(AppBottomNavBar), findsNothing);
    expect(find.byType(ColisItemCard), findsNWidgets(4));

    // Tap first parcel card to smoothly expand details
    await tester.tap(find.text('Cartons Électronique'));
    await tester.pumpAndSettle();

    expect(find.text('Référence colis'), findsOneWidget);
    expect(find.text('COL-8421'), findsOneWidget);

    // Tap back button to return to HomePage
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();

    expect(find.text('130 Articles'), findsOneWidget);
    expect(find.byType(AppBottomNavBar), findsOneWidget);
  });
}
