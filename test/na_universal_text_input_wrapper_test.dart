import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';

void main() {
  setUpAll(() {
    MapLocalization.delegate.translations = {
      const Locale('en', 'US'): jsonDecode(
        File('lib/i18n/en_US.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    };
  });

  /// Mirrors the exercises: the answer is kept by the parent, which unfocuses
  /// as soon as the answer is complete.
  Future<NAnswerAttempt> pumpField(WidgetTester tester) async {
    final attempt = NAnswerAttempt();
    var value = '';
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
            builder: (context, setState) => NaUniversalTextInputWrapper(
              attempt: attempt,
              fieldKey: 'a',
              value: value,
              correctValues: const ['あう'],
              onChanged: (newValue) {
                if (newValue == 'あう') {
                  FocusManager.instance.primaryFocus?.unfocus();
                }
                setState(() => value = newValue);
              },
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return attempt;
  }

  testWidgets('completing the answer and unfocusing stays perfect',
      (tester) async {
    final attempt = await pumpField(tester);

    await tester.enterText(find.byType(TextField), 'あ');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pumpAndSettle();

    expect(attempt.outcome, NAttemptOutcome.perfect);
  });

  testWidgets('leaving with a wrong answer counts against the attempt',
      (tester) async {
    final attempt = await pumpField(tester);

    await tester.enterText(find.byType(TextField), 'ん');
    await tester.pump();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    expect(attempt.outcome, NAttemptOutcome.corrected);
  });

  testWidgets('leaving a correct beginning does not count', (tester) async {
    final attempt = await pumpField(tester);

    await tester.enterText(find.byType(TextField), 'あ');
    await tester.pump();
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pumpAndSettle();

    expect(attempt.outcome, NAttemptOutcome.perfect);
  });

  testWidgets('a hint is recorded on the attempt', (tester) async {
    final attempt = await pumpField(tester);

    tester
        .state<NUniversalTextInputState>(find.byType(NUniversalTextInput))
        .giveHint();
    await tester.pumpAndSettle();

    expect(attempt.isHinted('a'), isTrue);
    expect(attempt.outcome, NAttemptOutcome.hinted);
  });
}
