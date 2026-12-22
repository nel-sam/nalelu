import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menus/numbers_menu.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:provider/provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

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

  testWidgets('opens the direct ten-question age exercise', (tester) async {
    await pumpLocalizedApp(tester, const NumbersMenu());

    await tester.tap(find.byType(SquareMenuCard).at(1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('1 / 10'), findsOneWidget);
    expect(find.byKey(const ValueKey('age-balloons-hero')), findsOneWidget);
    expect(find.byKey(const ValueKey('age-progress-9')), findsOneWidget);
    expect(find.byType(NaUniversalTextInputWrapper), findsOneWidget);

    await tester.tap(find.byTooltip('Information'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.byType(NCoachTipSheet), findsOneWidget);
    expect(find.text('Write the age as a Sino Japanese number followed by さい.'),
        findsOneWidget);
    await tester.tap(find.text('Got it'));
    await tester.pump();

    final nav = Provider.of<ExerciseNavNotifier>(
      tester.element(find.byType(TextField)),
      listen: false,
    );
    final state = nav.getActive();
    await tester.enterText(find.byType(TextField), state.correctAnswers.first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(NExerciseRewardSheet), findsOneWidget);
    expect(
        find.text('You got the age right. Keep practicing!'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const ValueKey('reward-answers')),
        matching: find.text(state.correctAnswers.first),
      ),
      findsOneWidget,
    );
  });
}
