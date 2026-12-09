import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:trackticle/app.dart';
import 'package:trackticle/core/widgets/widgets.dart';

void main() {
  testWidgets(
      'Trackticle SplashPage transitions to HomePage and opens transitaire colis',
      (tester) async {
    await tester.pumpWidget(const TrackticleApp());
    // Wait for Lottie + typing + upward wave transition + HomePage gauge
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.byType(ArticleGauge), findsOneWidget);
    expect(find.text('130'), findsOneWidget);
    expect(find.text('Articles non récupérés'), findsOneWidget);
    expect(find.text('Vos transitaires avec vos colis'), findsOneWidget);
    expect(find.byType(AppInput), findsOneWidget);
    expect(find.byType(ArticleTrackingCard), findsNWidgets(4));

    // Search for a specific forwarder and clear via "x" button
    await tester.enterText(find.byType(AppInput), 'ZIPGO');
    await tester.pumpAndSettle();
    expect(find.byType(ArticleTrackingCard), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ArticleTrackingCard),
        matching: find.text('ZIPGO'),
      ),
      findsOneWidget,
    );

    await tester.tap(find.byIcon(Icons.close_rounded));
    await tester.pumpAndSettle();
    expect(find.byType(ArticleTrackingCard), findsNWidgets(4));
    expect(find.text('COM MADA'), findsOneWidget);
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
    expect(find.text('Récupérés'), findsOneWidget);
    expect(find.byType(ColisItemCard), findsWidgets);

    // Tap first parcel card to smoothly expand details
    await tester.tap(find.text('COL-8421'));
    await tester.pumpAndSettle();

    expect(find.text('Origine'), findsOneWidget);
    expect(find.text('Destination'), findsOneWidget);

    // Tap back button to return to HomePage
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle();

    expect(find.byType(ArticleGauge), findsOneWidget);
    expect(find.byType(AppBottomNavBar), findsOneWidget);
  });
}
