import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/menus/kanji_progress/kanji_detail_dialog.dart';
import 'package:nalelu/widgets/menus/kanji_progress/kanji_progress_dashboard.dart';
import 'package:nalelu/widgets/shared/kanji_phrase_card.dart';
import 'package:nalelu/widgets/shared/kanji_summary.dart';
import 'package:nalelu/widgets/shared/kanji_tile.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nalelu/widgets/shared/na_section_header.dart';

import 'support/app.dart';

/// The Kanji progress dashboard opened from a level's progress card.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Read lazily: the bank translates its entries when first used, which has
  // to happen after the app has loaded its translations.
  List<Kanji> bank() => KanjiLevel.n5.bank;
  Kanji learning() => bank()[0];
  Kanji mastered() => bank()[1];
  Kanji fresh() => bank()[2];

  testWidgets('the progress card opens the level dashboard', (tester) async {
    await _openDashboard(tester);

    expect(
      find.text(NA.t('kanji_progress', inserts: [KanjiLevel.n5.label])),
      findsOneWidget,
    );
    // Nothing practiced yet: two empty sections, every kanji is new.
    expect(find.text(NA.t('kanji_section_empty')), findsNWidgets(2));
    expect(_countIn(tester, KanjiProgressStatus.learning), 0);
    expect(_countIn(tester, KanjiProgressStatus.mastered), 0);
    expect(_countIn(tester, KanjiProgressStatus.newKanji), bank().length);

    // Bold, left-aligned page title like the other screens, not an AppBar.
    expect(find.byType(AppBar), findsNothing);
    expect(find.byType(NaPageHeader), findsOneWidget);
  });

  testWidgets('sections are learning, mastered, then new', (tester) async {
    await _openDashboard(tester);
    await _practice(tester, learning(), times: 1);
    await _practice(tester, mastered(), times: 3);

    final learningY = _top(tester, _section(KanjiProgressStatus.learning));
    final masteredY = _top(tester, _section(KanjiProgressStatus.mastered));
    final newY = _top(tester, _section(KanjiProgressStatus.newKanji));
    expect(learningY, lessThan(masteredY));
    expect(masteredY, lessThan(newY));

    // Each kanji sits under its own section, colored by its status.
    final learningTileY = _top(tester, _tile(learning()));
    final masteredTileY = _top(tester, _tile(mastered()));
    expect(learningTileY, inExclusiveRange(learningY, masteredY));
    expect(masteredTileY, inExclusiveRange(masteredY, newY));
    expect(_tileStatus(tester, learning()), KanjiProgressStatus.learning);
    expect(_tileStatus(tester, mastered()), KanjiProgressStatus.mastered);
    expect(_countIn(tester, KanjiProgressStatus.learning), 1);
    expect(_countIn(tester, KanjiProgressStatus.mastered), 1);
    expect(_countIn(tester, KanjiProgressStatus.newKanji), bank().length - 2);
    expect(find.text(NA.t('kanji_section_empty')), findsNothing);

    // Every expand arrow lines up at the right edge, whatever the title.
    final arrowRights = [
      for (final status in KanjiProgressStatus.values)
        tester
            .getTopRight(find.descendant(
              of: _section(status),
              matching: find.byIcon(Icons.keyboard_arrow_down),
            ))
            .dx,
    ];
    expect(arrowRights.toSet(), hasLength(1));
    expect(
      arrowRights.first,
      greaterThan(
          tester.getSize(find.byType(KanjiProgressDashboard)).width - 70),
    );
  });

  testWidgets('tiles show the translation below the kanji', (tester) async {
    await _openDashboard(tester);
    await _practice(tester, learning(), times: 1);

    expect(
      find.descendant(
        of: _tile(learning()),
        matching: find.text(learning().translation),
      ),
      findsOneWidget,
    );
    final translation = tester.widget<Text>(
      find.descendant(
        of: _tile(learning()),
        matching: find.text(learning().translation),
      ),
    );
    expect(translation.maxLines, 1);
    expect(translation.overflow, TextOverflow.ellipsis);
  });

  testWidgets('each section collapses and expands', (tester) async {
    await _openDashboard(tester);
    await _practice(tester, learning(), times: 1);

    await tapAndSettle(tester, _section(KanjiProgressStatus.learning));
    expect(_tile(learning()), findsNothing);
    expect(_section(KanjiProgressStatus.mastered), findsOneWidget);

    await tapAndSettle(tester, _section(KanjiProgressStatus.learning));
    expect(_tile(learning()), findsOneWidget);

    await tapAndSettle(tester, _section(KanjiProgressStatus.newKanji));
    expect(_tile(fresh()), findsNothing);
  });

  testWidgets('tapping a kanji shows its details and examples', (tester) async {
    await _openDashboard(tester);
    await _practice(tester, learning(), times: 2);

    await tapAndSettle(tester, _tile(learning()));
    expect(find.byType(KanjiDetailDialog), findsOneWidget);

    final summary = tester.widget<KanjiSummary>(find.byType(KanjiSummary));
    expect(summary.kanji.kanji, learning().kanji);
    expect(summary.masteryCount, 2);
    expect(_inDialog(find.text(learning().translation.toUpperCase())),
        findsOneWidget);
    expect(_inDialog(find.text(learning().kunYomi)), findsOneWidget);
    expect(_inDialog(find.text(learning().onYomi)), findsOneWidget);
    expect(find.byKey(const ValueKey('kanji-summary-star')), findsNothing);

    // Every example sentence, with the practiced reading filled in.
    final phrases = tester
        .widgetList<KanjiPhraseCard>(find.byType(KanjiPhraseCard))
        .toList();
    expect(phrases.map((card) => card.phrase.translation),
        learning().phraseAnswers.map((phrase) => phrase.translation));
    expect(phrases.every((card) => card.revealAnswer), isTrue);

    await tapAndSettle(tester, _inDialog(find.text(NA.t('kanji_done'))));
    expect(find.byType(KanjiDetailDialog), findsNothing);
    expect(find.byType(KanjiProgressDashboard), findsOneWidget);
  });

  testWidgets('a mastered kanji shows the star', (tester) async {
    await _openDashboard(tester);
    await _practice(tester, mastered(), times: 3);

    await tapAndSettle(tester, _tile(mastered()));
    expect(find.byKey(const ValueKey('kanji-summary-star')), findsOneWidget);
    expect(
      tester.widget<KanjiSummary>(find.byType(KanjiSummary)).masteryCount,
      3,
    );
  });
}

Future<void> _openDashboard(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(WideMenuCard, NA.t('kanji')),
  );
  await tapAndSettle(
    tester,
    find.byKey(ValueKey('kanji-level-progress-${KanjiLevel.n5.name}')),
  );
  await pumpUntilFound(tester, find.byType(KanjiProgressDashboard));
}

/// Records practice through the dashboard's store; the dashboard listens to
/// it, like it would after finishing a session.
Future<void> _practice(
  WidgetTester tester,
  Kanji kanji, {
  required int times,
}) async {
  final store = tester
      .widget<KanjiProgressDashboard>(find.byType(KanjiProgressDashboard))
      .store;
  for (var i = 0; i < times; i++) {
    await store.recordResult(KanjiLevel.n5, kanji.kanji, StudyResult.perfect);
  }
  await settle(tester);
}

Finder _section(KanjiProgressStatus status) =>
    find.byKey(ValueKey('kanji-progress-section-${status.name}'));

Finder _tile(Kanji kanji) =>
    find.byKey(ValueKey('kanji-progress-tile-${kanji.kanji}'));

Finder _inDialog(Finder finder) =>
    find.descendant(of: find.byType(KanjiDetailDialog), matching: finder);

KanjiProgressStatus _tileStatus(WidgetTester tester, Kanji kanji) =>
    tester.widget<KanjiTile>(_tile(kanji)).status;

/// The count the section header shows.
int? _countIn(WidgetTester tester, KanjiProgressStatus status) =>
    tester.widget<NaSectionHeader>(_section(status)).count;

double _top(WidgetTester tester, Finder finder) => tester.getTopLeft(finder).dy;
