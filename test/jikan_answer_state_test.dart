import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_check_badge.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/jikan_exercise_state_area.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Jikan fields use shared answer feedback and hint behavior',
      (tester) async {
    final state = JikanExerciseState(
      hour: '01',
      min: '02',
      sec: '03',
      correctHours: ['あい'],
      correctMins: ['う'],
      correctSecs: ['え'],
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Scaffold(
          body: JikanExerciseStateArea(
            header: const SizedBox.shrink(),
            state: state,
            canGoPrevious: false,
            onPrevious: () {},
            onNext: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final hourField = find.byKey(const ValueKey('jikan-field-時'));
    expect(
      find.descendant(
        of: hourField,
        matching: find.byKey(
          const ValueKey('universal-text-input-dot-0'),
        ),
      ),
      findsNothing,
    );
    expect(find.text('時'), findsOneWidget);
    expect(find.byType(NUniversalTextInput), findsNWidgets(3));
    expect(find.byType(TextField), findsNWidgets(3));
    final unitBadge = find
        .ancestor(
          of: find.text('時'),
          matching: find.byType(Container),
        )
        .first;
    expect(
      (tester.getRect(unitBadge).center.dy -
              tester.getRect(hourField).center.dy)
          .abs(),
      lessThanOrEqualTo(1),
    );
    await tester.enterText(find.byType(TextField).first, 'あ');
    await tester.pump();

    final correctColor = naleluLightTheme.colorScheme.tertiary;
    final textField = tester.widget<TextField>(find.byType(TextField).first);
    expect(textField.style?.color, correctColor);
    expect(
      find.descendant(of: hourField, matching: find.byType(NRewardCheckBadge)),
      findsNothing,
    );

    await tester.enterText(find.byType(TextField).first, 'あい');
    await tester.pump();
    expect(
      find.descendant(of: hourField, matching: find.byType(NRewardCheckBadge)),
      findsOneWidget,
    );

    final minuteField = find.byKey(const ValueKey('jikan-field-分'));
    // The hour is done, so the hint moves on to the minutes.
    await tester.tap(find.text('Hint'));
    await tester.pump();
    expect(state.attempt.isHinted('minute'), isTrue);
    expect(state.userMin, 'う');
    expect(
      find.descendant(
          of: minuteField, matching: find.byType(NRewardCheckBadge)),
      findsNothing,
    );
    expect(state.attempt.countsTowardMastery, isFalse);
  });

  testWidgets('with the keyboard closed, Hint helps the last used field',
      (tester) async {
    final state = JikanExerciseState(
      hour: '01',
      min: '02',
      sec: '03',
      correctHours: ['あい'],
      correctMins: ['うえ'],
      correctSecs: ['お'],
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Scaffold(
          body: JikanExerciseStateArea(
            header: const SizedBox.shrink(),
            state: state,
            canGoPrevious: false,
            onPrevious: () {},
            onNext: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(1), 'う');
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();
    expect(state.attempt.hadIncorrectAnswer, isFalse);

    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();

    expect(state.userHour, isEmpty);
    expect(state.userMin, 'うえ');
    for (final input in tester.stateList<NUniversalTextInputState>(
      find.byType(NUniversalTextInput),
    )) {
      expect(input.hasFocus, isFalse);
    }
  });
}
