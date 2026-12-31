import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/coach/coach_question_page.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

void main() {
  testWidgets('has only Previous and Next, and Next waits for an answer',
      (tester) async {
    final question = const NChoiceQuestion(
      id: 'q002',
      question: 'これは___',
      correctAnswerIndex: 0,
      choices: ['なん'],
      testedAbilities: [],
    ).withUnknownChoice();
    int? selected;
    var previousTaps = 0;
    var nextTaps = 0;

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => CoachQuestionPage(
              question: question,
              selectedChoice: selected,
              progressPercentage: 0,
              onSelect: (choice) => setState(() => selected = choice),
              onPrevious: () => previousTaps++,
              onNext: () => nextTaps++,
              nextEnabled: selected != null,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Clear'), findsNothing);
    expect(find.text('Hint'), findsNothing);

    await tester.tap(find.text('Next'));
    expect(nextTaps, 0);

    await tester.tap(find.byType(ListTile).first);
    await tester.pumpAndSettle();
    expect(selected, 0);

    await tester.tap(find.text('Next'));
    await tester.tap(find.byTooltip('Previous'));
    expect(nextTaps, 1);
    expect(previousTaps, 1);
  });
}
