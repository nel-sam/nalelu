import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_hero_card.dart';

void main() {
  Future<void> pump(WidgetTester tester, Widget card) => tester.pumpWidget(
        MaterialApp(
          theme: naleluLightTheme,
          home: Scaffold(
            body: Align(
              alignment: Alignment.topCenter,
              child: SizedBox(width: 300, child: card),
            ),
          ),
        ),
      );

  Finder cardMaterial() => find
      .descendant(of: find.byType(NHeroCard), matching: find.byType(Material))
      .first;

  testWidgets('the ledge shows below the card at full width', (tester) async {
    await pump(
      tester,
      const NHeroCard(
        color: Colors.black,
        ledgeColor: Colors.orange,
        ledgeHeight: 8,
        child: SizedBox(height: 100),
      ),
    );

    final outer = tester.getRect(find.byType(NHeroCard));
    final card = tester.getRect(cardMaterial());
    expect(outer.width, 300);
    expect(card.width, outer.width);
    expect(card.top, outer.top);
    expect(outer.bottom - card.bottom, 8);
  });

  testWidgets('padding goes inside the card', (tester) async {
    await pump(
      tester,
      const NHeroCard(
        color: Colors.black,
        ledgeColor: Colors.orange,
        padding: EdgeInsets.all(20),
        child: SizedBox(key: ValueKey('content'), height: 50),
      ),
    );

    final card = tester.getRect(cardMaterial());
    final content = tester.getRect(find.byKey(const ValueKey('content')));
    expect(content.top - card.top, 20);
    expect(card.bottom - content.bottom, 20);
  });

  testWidgets('NaHeroCard is a dark ink card on a primary ledge',
      (tester) async {
    await pump(tester, const NaHeroCard(child: SizedBox(height: 50)));

    final colors = naleluLightTheme.colorScheme;
    final hero = tester.widget<NHeroCard>(find.byType(NHeroCard));
    expect(hero.color, colors.onSecondary);
    expect(hero.ledgeColor, colors.primary);
    expect(hero.ledgeHeight, 8);
    expect(hero.radius, 28);
    expect(tester.widget<Material>(cardMaterial()).color, colors.onSecondary);
  });
}
