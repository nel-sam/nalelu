import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('shows the shared Nice reward after an unhinted correct answer',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: const CountingExercise(),
      ),
    );
    await tester.pumpAndSettle();

    final answer = tester.widget<CountingExerciseStateArea>(
      find.byType(CountingExerciseStateArea),
    );
    await tester.enterText(
      find.byType(TextField),
      answer.state.expectedAnswer,
    );
    await tester.pumpAndSettle();

    expect(find.byType(ExerciseRewardSheet), findsOneWidget);
    expect(find.text('Nice!'), findsOneWidget);
    expect(find.text('You got it right. Keep counting!'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(ExerciseRewardSheet),
        matching: find.text('Next'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('2 / 12'), findsOneWidget);
  });
}
