import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_categories_menu.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_category_tile.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';

import 'support/answer_input.dart';
import 'support/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a session only asks about the selected categories',
      (tester) async {
    await _openCategories(tester);
    final total = CountCategory.values.length;
    expect(_cardCount(total, total), findsOneWidget);

    // Keep only Books and Slices.
    await tapAndSettle(tester, find.text(NA.t('clear')));
    expect(_cardCount(0, total), findsOneWidget);
    await tapAndSettle(tester, _tile(CountCategory.books));
    await tapAndSettle(tester, _tile(CountCategory.slices));
    expect(_cardCount(2, total), findsOneWidget);

    await tapAndSettle(tester, find.text(NA.t('start')));
    const allowed = {CountCategory.books, CountCategory.slices};
    for (var i = 0; i < 5; i++) {
      expect(allowed, contains(_activeQuestion(tester).category));
      await tapAndSettle(tester, find.text(NA.t('next')));
    }
  });

  testWidgets('the selection is remembered after leaving', (tester) async {
    await _openCategories(tester);
    await tapAndSettle(tester, _tile(CountCategory.people));
    final total = CountCategory.values.length;
    expect(_cardCount(total - 1, total), findsOneWidget);

    await tapAndSettle(tester, find.byTooltip('Back'));
    await tapAndSettle(tester, find.text(NA.t('counting')));
    expect(_cardCount(total - 1, total), findsOneWidget);
    expect(
      tester.widget<CountingCategoryTile>(_tile(CountCategory.people)).selected,
      isFalse,
    );
  });

  testWidgets('answering updates the category status', (tester) async {
    await _openCategories(tester);
    await tapAndSettle(tester, find.text(NA.t('clear')));
    await tapAndSettle(tester, _tile(CountCategory.fishes));
    expect(_status(tester, CountCategory.fishes), NA.t('counting_new'));

    await tapAndSettle(tester, find.text(NA.t('start')));
    await typeSlowly(
      tester,
      answerInput(),
      _activeQuestion(tester).expectedAnswer,
    );
    await continueFromRewardSheet(tester, NA.t('next'));
    await tapAndSettle(tester, find.byTooltip('Back'));

    await pumpUntilFound(tester, find.byType(CountingCategoriesMenu));
    expect(
      _status(tester, CountCategory.fishes),
      NA.t('counting_just_started'),
    );
  });
}

Future<void> _openCategories(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('numbersExercise')),
  );
  await tapAndSettle(tester, find.text(NA.t('counting')));
}

Finder _tile(CountCategory category) =>
    find.byKey(ValueKey('counting-category-${category.key}'));

Finder _cardCount(int selected, int total) => find.text(
      NA.t(
        'counting_categories_selected',
        inserts: [selected.toString(), total.toString()],
      ),
    );

String _status(WidgetTester tester, CountCategory category) =>
    tester.widget<CountingCategoryTile>(_tile(category)).status;

CountExerciseState _activeQuestion(WidgetTester tester) => tester
    .widget<CountingExerciseStateArea>(find.byType(CountingExerciseStateArea))
    .state;
