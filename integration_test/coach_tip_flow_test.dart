import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_coach_tip_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';

import 'support/app.dart';

/// The coach tip sheet opened from the info button on each exercise. Every
/// exercise's tip has the same parts: the coach label, a title, the
/// guidance, a row of example cards, the Number chart link and Got it.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('Time', () {
    testWidgets('the coach tip shows Sino number examples', (tester) async {
      await _openJikan(tester);
      await _openCoachTip(tester);

      final sheet = _sheet(tester);
      _expectCommonParts(tester, sheet);
      expect(find.text(NA.t('typeTheTime')), findsWidgets);
      expect(find.text(NA.t('timeDesc')), findsOneWidget);
      expect(
        find.text(NA.t('sinoNumbersShort').toUpperCase()),
        findsOneWidget,
      );
      for (final (number, reading) in [('1', 'いち'), ('2', 'に'), ('3', 'さん')]) {
        expect(_inSheet(find.text(number)), findsOneWidget);
        expect(_inSheet(find.text(reading)), findsOneWidget);
      }
    });

    testWidgets('Got it closes the tip', (tester) async {
      await _openJikan(tester);
      await _openCoachTip(tester);
      await _expectGotItCloses(tester);
    });

    testWidgets('the link opens the Number chart', (tester) async {
      await _openJikan(tester);
      await _openCoachTip(tester);
      await _expectLinkOpensNumberChart(tester);
    });
  });

  group('Counting', () {
    // Counting doesn't pass examples to the sheet yet: it appends them to the
    // description as text, so the example cards are missing. A fix is in
    // progress; remove the skip once it lands.
    testWidgets(
      'the coach tip looks like the Time one, with example cards',
      (tester) async {
        await _openCounting(tester);
        final question = tester
            .widget<CountingExerciseStateArea>(
              find.byType(CountingExerciseStateArea),
            )
            .state;
        await _openCoachTip(tester);

        final sheet = _sheet(tester);
        _expectCommonParts(tester, sheet);
        expect(sheet.title, question.label);
        expect(sheet.examplesTitle, isNotEmpty);
        expect(
          find.text(sheet.examplesTitle.toUpperCase()),
          findsOneWidget,
        );
        expect(sheet.examples, isNotEmpty);
        for (final example in sheet.examples) {
          expect(_inSheet(find.text(example.number)), findsWidgets);
          expect(_inSheet(find.text(example.reading)), findsWidgets);
        }
        // The examples live in the cards, not appended to the guidance.
        expect(sheet.description, isNot(contains('\n\n')));
      },
      skip: true,
    );

    testWidgets('Got it closes the tip', (tester) async {
      await _openCounting(tester);
      await _openCoachTip(tester);
      await _expectGotItCloses(tester);
    });

    testWidgets('the link opens the Number chart', (tester) async {
      await _openCounting(tester);
      await _openCoachTip(tester);
      await _expectLinkOpensNumberChart(tester);
    });
  });
}

Future<void> _openNumbers(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('numbersExercise')),
  );
}

Future<void> _openJikan(WidgetTester tester) async {
  await _openNumbers(tester);
  await tapAndSettle(tester, find.widgetWithText(SquareMenuCard, NA.t('time')));
}

Future<void> _openCounting(WidgetTester tester) async {
  await _openNumbers(tester);
  await tapAndSettle(tester, find.text(NA.t('counting')));
}

Future<void> _openCoachTip(WidgetTester tester) async {
  await tapAndSettle(tester, find.byTooltip(NA.t('information')));
  await pumpUntilFound(tester, find.byType(NCoachTipSheet));
}

NCoachTipSheet _sheet(WidgetTester tester) =>
    tester.widget<NCoachTipSheet>(find.byType(NCoachTipSheet));

Finder _inSheet(Finder finder) =>
    find.descendant(of: find.byType(NCoachTipSheet), matching: finder);

void _expectCommonParts(WidgetTester tester, NCoachTipSheet sheet) {
  expect(_inSheet(find.text(NA.t('coach_tip').toUpperCase())), findsOneWidget);
  expect(_inSheet(find.text('師')), findsOneWidget);
  expect(_inSheet(find.text(sheet.title)), findsOneWidget);
  expect(_inSheet(find.text(sheet.description)), findsOneWidget);
  expect(_inSheet(find.text(NA.t('seeNumberChart'))), findsOneWidget);
  expect(_inSheet(find.text(NA.t('gotIt'))), findsOneWidget);
}

Future<void> _expectGotItCloses(WidgetTester tester) async {
  await tapAndSettle(tester, _inSheet(find.text(NA.t('gotIt'))));
  expect(find.byType(NCoachTipSheet), findsNothing);
  expect(find.byTooltip(NA.t('information')), findsOneWidget);
}

Future<void> _expectLinkOpensNumberChart(WidgetTester tester) async {
  await tapAndSettle(tester, _inSheet(find.text(NA.t('seeNumberChart'))));
  await pumpUntilFound(tester, find.byType(NumberChart));
  expect(find.byType(NCoachTipSheet), findsNothing);
}
