import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menus/doushi_pick_verbs/doushi_pick_verbs_menu.dart';
import 'package:nalelu/widgets/menus/verb_ending_label.dart';
import 'package:nalelu/widgets/shared/na_mastery_dashes.dart';

import 'support/answer_input.dart';
import 'support/app.dart';
import 'support/keyboard.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shows how many verbs match the filters and lists them all',
      (tester) async {
    await _openChooseVerbs(tester);
    // Irregular only.
    await tapAndSettle(
      tester,
      find.widgetWithText(ChoiceChip, NA.t('doushi_regular')),
    );
    await _openPickVerbs(tester);

    final irregular = doushiBank.where((verb) => verb.isIrregular).toList();
    expect(_menu(tester).matchingVerbs, hasLength(irregular.length));
    expect(
      find.text(
        NA.t(
          'doushi_filters_match_count',
          inserts: [irregular.length.toString()],
        ),
      ),
      findsOneWidget,
    );

    // The list isn't limited to the filters: a regular verb is there too.
    final regular = doushiBank.firstWhere((verb) => !verb.isIrregular);
    await _search(tester, regular.infinitive);
    expect(_row(regular), findsOneWidget);

    await _search(tester, 'zzz');
    expect(find.text(NA.t('doushi_no_search_results')), findsOneWidget);
  });

  testWidgets('search finds a verb by its kanji and by its full hiragana',
      (tester) async {
    await _openChooseVerbs(tester);
    await _openPickVerbs(tester);

    // A verb written with kanji, whose reading belongs to no other verb.
    final verb = doushiBank.firstWhere(
      (verb) =>
          verb.infinitive != verb.infinitiveFurigana &&
          doushiBank
                  .where((other) =>
                      other.infinitive.contains(verb.infinitive) ||
                      other.infinitiveFurigana
                          .contains(verb.infinitiveFurigana))
                  .length ==
              1,
    );
    // Verb rows only; group cards are keyed doushi-pick-group-*.
    final rows = find.byWidgetPredicate((widget) {
      final key = widget.key;
      return key is ValueKey<String> &&
          key.value.startsWith('doushi-pick-') &&
          !key.value.startsWith('doushi-pick-group-');
    });

    await _search(tester, verb.infinitive);
    expect(_row(verb), findsOneWidget);
    expect(rows, findsOneWidget);

    await _search(tester, verb.infinitiveFurigana);
    expect(_row(verb), findsOneWidget);
    expect(rows, findsOneWidget);
  });

  testWidgets('verbs picked across searches become the session',
      (tester) async {
    await _openChooseVerbs(tester);
    await tapAndSettle(
      tester,
      find.widgetWithText(ChoiceChip, NA.t('doushi_regular')),
    );
    await _openPickVerbs(tester);

    final irregular = doushiBank.firstWhere((verb) => verb.isIrregular);
    final regular = doushiBank.firstWhere((verb) => !verb.isIrregular);

    // Find the irregular verb by its meaning.
    await _search(tester, irregular.translation.toUpperCase());
    await tapAndSettle(tester, _row(irregular));
    expect(_startButton(1), findsOneWidget);

    // Then the regular verb, which the filters exclude, by its reading.
    await _search(tester, regular.infinitiveFurigana);
    await tapAndSettle(tester, _row(regular));
    expect(_startButton(2), findsOneWidget);

    // Clearing the search keeps both.
    await _search(tester, '');
    expect(_startButton(2), findsOneWidget);

    await tapAndSettle(tester, _startButton(2));
    final session = tester.widget<DoushiExercise>(find.byType(DoushiExercise));
    expect(
      session.selectedVerbs.map((verb) => verb.infinitive),
      unorderedEquals([irregular.infinitive, regular.infinitive]),
    );
    expect(
      [irregular.infinitive, regular.infinitive],
      contains(_activeInfinitive(tester)),
    );
  });

  testWidgets('a group checkbox selects the whole group and Clear empties it',
      (tester) async {
    await _openChooseVerbs(tester);
    await _openPickVerbs(tester);

    // The first group on screen.
    final ending = VerbEndingType.values.firstWhere(
      (ending) => doushiBank.any((verb) => verb.verbEndingType == ending),
    );
    final groupVerbs =
        doushiBank.where((verb) => verb.verbEndingType == ending).toList();
    final groupCheckbox = find
        .descendant(
          of: find.byKey(ValueKey('doushi-pick-group-${ending.name}')),
          matching: find.byType(Checkbox),
        )
        .first;
    expect(_startButtonEnabled(tester, 0), isFalse);

    await tapAndSettle(tester, groupCheckbox);
    await pause(tester);
    expect(tester.widget<Checkbox>(groupCheckbox).value, isTrue);
    expect(_startButton(groupVerbs.length), findsOneWidget);

    await tapAndSettle(tester, _row(groupVerbs.first));
    await pause(tester);
    expect(tester.widget<Checkbox>(groupCheckbox).value, isNull);
    expect(_startButton(groupVerbs.length - 1), findsOneWidget);

    await tapAndSettle(tester, find.text(NA.t('clear')));
    await pause(tester);
    expect(tester.widget<Checkbox>(groupCheckbox).value, isFalse);
    expect(_startButtonEnabled(tester, 0), isFalse);
  });

  testWidgets('Select all picks every verb and a group collapses',
      (tester) async {
    await _openChooseVerbs(tester);
    await _openPickVerbs(tester);

    await tapAndSettle(
      tester,
      find.widgetWithText(TextButton, NA.t('selectall')),
    );
    await pause(tester);
    expect(_startButton(doushiBank.length), findsOneWidget);

    // The first group on screen.
    final ending = VerbEndingType.values.firstWhere(
      (ending) => doushiBank.any((verb) => verb.verbEndingType == ending),
    );
    final firstVerb =
        doushiBank.firstWhere((verb) => verb.verbEndingType == ending);
    final header = find.descendant(
      of: find.byKey(ValueKey('doushi-pick-group-${ending.name}')),
      matching: find.text(verbEndingLabel(ending)),
    );
    expect(_row(firstVerb), findsOneWidget);

    await tapAndSettle(tester, header);
    await pause(tester);
    expect(_row(firstVerb), findsNothing);
    // Collapsing doesn't touch the selection.
    expect(_startButton(doushiBank.length), findsOneWidget);

    await tapAndSettle(tester, header);
    await pause(tester);
    expect(_row(firstVerb), findsOneWidget);
  });

  testWidgets('finishing a picked verb shows its progress on return',
      (tester) async {
    await _openChooseVerbs(tester);
    await _openPickVerbs(tester);

    final verb = doushiBank.firstWhere((verb) => !verb.isIrregular);
    await _search(tester, verb.infinitive);
    expect(_dashes(tester, verb), 0);
    await tapAndSettle(tester, _row(verb));
    await tapAndSettle(tester, _startButton(1));

    final state = tester
        .widget<DoushiExerciseStateArea>(find.byType(DoushiExerciseStateArea))
        .state;
    for (final form in state.forms) {
      await typeSlowly(tester, answerInput(), form.answer.kanaWord);
    }
    // One verb, so the sheet finishes the session and returns here.
    await continueFromRewardSheet(tester, NA.t('finish_session'));
    await pumpUntilFound(tester, find.byType(DoushiPickVerbsMenu));
    // The answer field is gone, and the keyboard with it.
    await hideKeyboard(tester);

    expect(_dashes(tester, verb), 1);
    expect(_startButton(1), findsOneWidget);
  });

}

Future<void> _openChooseVerbs(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('verbs')),
  );
  await tapAndSettle(tester, find.text(NA.t('doushi_choose_verbs')));
}

Future<void> _openPickVerbs(WidgetTester tester) =>
    tapAndSettle(tester, find.text(NA.t('doushi_pick_individual')));

DoushiPickVerbsMenu _menu(WidgetTester tester) =>
    tester.widget<DoushiPickVerbsMenu>(find.byType(DoushiPickVerbsMenu));

Finder _row(Doushi verb) =>
    find.byKey(ValueKey('doushi-pick-${verb.infinitive}'));

Finder _startButton(int count) => find.text(
      '${NA.t('doushi_start_with')} $count ${NA.t('doushi_verb_count')}',
    );

bool _startButtonEnabled(WidgetTester tester, int count) => tester
    .widget<ButtonStyleButton>(
      find.ancestor(
        of: _startButton(count),
        // FilledButton.icon is a private ButtonStyleButton subclass.
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ),
    )
    .enabled;

/// The list only builds rows near the screen, so search to bring a verb in.
/// An empty [query] clears the search.
Future<void> _search(WidgetTester tester, String query) async {
  if (query.isEmpty) {
    await tester.enterText(find.byType(TextField), '');
    await settle(tester);
    return;
  }
  // The page's only TextField is the search field.
  await typeSlowly(tester, find.byType(TextField), query);
  // Done closes the keyboard, which hides Start while it's open.
  await hideKeyboard(tester);
}

int _dashes(WidgetTester tester, Doushi verb) => tester
    .widget<NaMasteryDashes>(
      find.descendant(of: _row(verb), matching: find.byType(NaMasteryDashes)),
    )
    .completedCount;

String _activeInfinitive(WidgetTester tester) => tester
    .widget<DoushiExerciseStateArea>(find.byType(DoushiExerciseStateArea))
    .state
    .doushi
    .infinitive;
