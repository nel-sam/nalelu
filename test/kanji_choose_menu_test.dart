import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/menus/kanji_choose_menu.dart';
import 'package:nalelu/widgets/shared/kanji_tile.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets(
    'Learning filter includes one or two completions, but excludes new and mastered kanji',
    (tester) async {
      tester.view.physicalSize = const Size(390, 844);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      final store = await KanjiStudyStore.load();
      addTearDown(store.dispose);

      final kanji = KanjiLevel.n5.bank;
      final newKanji = kanji[0].kanji;
      final learnedOnce = kanji[1].kanji;
      final learnedTwice = kanji[2].kanji;
      final masteredKanji = kanji[3].kanji;

      await store.recordResult(
          KanjiLevel.n5, learnedOnce, StudyResult.perfect);
      await store.recordResult(
          KanjiLevel.n5, learnedTwice, StudyResult.perfect);
      await store.recordResult(
          KanjiLevel.n5, learnedTwice, StudyResult.perfect);
      for (var practice = 0; practice < 3; practice++) {
        await store.recordResult(
            KanjiLevel.n5, masteredKanji, StudyResult.perfect);
      }

      await tester.pumpWidget(
        MaterialApp(
          theme: naleluLightTheme,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          home: KanjiChooseMenu(store: store),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Learning'));
      await tester.pumpAndSettle();

      expect(find.text(learnedOnce), findsOneWidget);
      expect(find.text(learnedTwice), findsOneWidget);
      expect(find.text(newKanji), findsNothing);
      expect(find.text(masteredKanji), findsNothing);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('a large level only builds the tiles on screen', (tester) async {
    final store = await KanjiStudyStore.load(premiumLevels: true);
    addTearDown(store.dispose);
    await store.setEnabledLevels({KanjiLevel.n1});

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: KanjiChooseMenu(store: store),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.widgetList(find.byType(KanjiTile)).length, lessThan(200));

    final last = find.text(KanjiLevel.n1.bank.last.kanji);
    expect(last, findsNothing);
    final scrollable = find.descendant(
      of: find.byType(CustomScrollView),
      matching: find.byType(Scrollable),
    );
    final position = tester.state<ScrollableState>(scrollable).position;
    position.jumpTo(position.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(last, findsOneWidget);
  });
}
