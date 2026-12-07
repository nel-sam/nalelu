import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';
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
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Scaffold(
          body: JikanExerciseStateArea(
            state: state,
            canGoPrevious: false,
            onPrevious: () {},
            onClear: () {},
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
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: hourField,
        matching: find.byKey(
          const ValueKey('universal-text-input-dot-1'),
        ),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: hourField,
        matching: find.byKey(
          const ValueKey('universal-text-input-dot-2'),
        ),
      ),
      findsNothing,
    );
    expect(find.byType(UniversalTextInput), findsNWidgets(3));
    expect(find.byType(TextField), findsNWidgets(3));
    await tester.enterText(find.byType(TextField).first, 'あ');
    await tester.pump();

    final correctColor = naleluLightTheme.colorScheme.tertiary;
    final textField = tester.widget<TextField>(find.byType(TextField).first);
    expect(textField.style?.color, correctColor);
    expect(
      find.descendant(of: hourField, matching: find.byType(RewardCheckBadge)),
      findsNothing,
    );

    await tester.enterText(find.byType(TextField).first, 'あい');
    await tester.pump();
    expect(
      find.descendant(of: hourField, matching: find.byType(RewardCheckBadge)),
      findsOneWidget,
    );

    final minuteField = find.byKey(const ValueKey('jikan-field-分'));
    await tester.tap(
      find.descendant(
        of: minuteField,
        matching: find.byIcon(Icons.info_outline),
      ),
    );
    await tester.pump();
    expect(state.minuteUsedHint, isTrue);
    expect(state.userMin, 'う');
    expect(
      find.descendant(of: minuteField, matching: find.byType(RewardCheckBadge)),
      findsNothing,
    );
    expect(state.getIsMinCorrect(), isFalse);
  });
}
