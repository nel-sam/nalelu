import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/suuji/number_results.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/menus/numbers_menu.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/recording_sync.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> pumpLocalizedApp(WidgetTester tester, Widget home) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: home,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens a fixed ten-question exercise directly from Numbers',
      (tester) async {
    final sync = RecordingSync.install();
    await pumpLocalizedApp(tester, const NumbersMenu());
    await tester.tap(find.byType(SquareMenuCard).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('1 / 10'), findsOneWidget);
    expect(find.text('Write the time in hiragana'), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-progress-9')), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-field-時')), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-field-分')), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-field-秒')), findsOneWidget);

    // NaleluApp supplies the ad below every page; the screen adds none.
    expect(find.byType(AdCard), findsNothing);

    final nav = Provider.of<ExerciseNavNotifier>(
      tester.element(find.byType(TextField).first),
      listen: false,
    );
    final state = nav.getActive();
    final fields = find.byType(TextField);

    await tester.enterText(fields.at(0), state.correctHours.first);
    await tester.pump();
    await tester.enterText(fields.at(1), state.correctMins.first);
    await tester.pump();
    await tester.enterText(fields.at(2), state.correctSecs.first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(NExerciseRewardSheet), findsOneWidget);
    expect(find.text('You wrote the time correctly!'), findsOneWidget);
    final preferences = await SharedPreferences.getInstance();
    expect(timeResults.read(preferences), {
      'hour:${int.parse(state.hour)}': [true],
      'minute:${int.parse(state.min)}': [true],
      'second:${int.parse(state.sec)}': [true],
    });
    expect([
      for (final event in sync.events) event.abilities
    ], [
      {'time_hour': StudyResult.perfect},
      {'time_minute': StudyResult.perfect},
      {'time_second': StudyResult.perfect},
    ]);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('reward-answers')),
        matching: find.text(state.correctHours.first),
      ),
      findsOneWidget,
    );
    expect(state.attempt.completionHandled, isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
  });
}
