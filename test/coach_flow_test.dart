import 'dart:convert';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/services/lang_coach_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/coach/coach.dart';
import 'package:nalelu/widgets/coach/coach_question_page.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:provider/provider.dart';

import 'support/fixed_config_service.dart';

/// Every question has the same choices, as the coach shuffles the questions.
final _questions = jsonEncode([
  for (final noun in ['シャツ', '(靴:くつ)', '(帽子:ぼうし)'])
    {
      'id': noun,
      'question': '$nounを___。',
      'tested-abilities': ['particle_o_object'],
      'correct-answer-index': 0,
      'choices': ['(着:き)ます', 'はきます', '(食:た)べ(物:もの)'],
    },
]);

const _kimasu = 0;
const _hakimasu = 1;
const _tabemono = 2;
const _unknown = 3;

void main() {
  late List<Map<String, dynamic>> posted;

  Future<void> openQuestions(WidgetTester tester) async {
    posted = [];
    final service = LangCoachService(
      baseUrl: 'http://x',
      client: MockClient((request) async {
        posted.add(jsonDecode(request.body) as Map<String, dynamic>);
        return http.Response.bytes(
          utf8.encode(jsonEncode({'feedback': '(助詞:じょし)を練習しましょう。'})),
          200,
        );
      }),
    );
    final config = ConfigNotifier(configService: FixedConfigService());
    addTearDown(config.dispose);
    await config.load();
    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: config,
        child: MaterialApp(
          theme: naleluLightTheme,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          home: Coach(questionJsonStr: _questions, service: service),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
  }

  Future<void> pick(WidgetTester tester, int choice) async {
    await tester.tap(find.byType(ListTile).at(choice));
    await tester.pumpAndSettle();
  }

  Future<void> next(WidgetTester tester) async {
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
  }

  Future<void> previous(WidgetTester tester) async {
    await tester.tap(find.byTooltip('Previous'));
    await tester.pumpAndSettle();
  }

  /// What the sentence on screen has after を, without the final 。
  String filledIn(WidgetTester tester) {
    final sentence = tester
        .widget<FuriganaText>(
          find
              .descendant(
                of: find.byType(CoachQuestionPage),
                matching: find.byType(FuriganaText),
              )
              .first,
        )
        .furiTexts
        .map((part) => part.text)
        .join();
    return sentence.substring(sentence.indexOf('を') + 1, sentence.length - 1);
  }

  testWidgets('changing the answer replaces all of the old one',
      (tester) async {
    await openQuestions(tester);
    expect(filledIn(tester), '___');

    for (final (choice, text) in [
      (_tabemono, '食べ物'),
      (_kimasu, '着ます'),
      (_hakimasu, 'はきます'),
      (_tabemono, '食べ物'),
      (_unknown, '___'),
      (_kimasu, '着ます'),
      (_kimasu, '着ます'),
    ]) {
      await pick(tester, choice);
      expect(filledIn(tester), text);
    }
  });

  testWidgets('changing the answer after coming back leaves nothing behind',
      (tester) async {
    await openQuestions(tester);
    await pick(tester, _tabemono);
    await next(tester);
    expect(filledIn(tester), '___');
    await pick(tester, _kimasu);
    await previous(tester);
    expect(filledIn(tester), '食べ物');

    await pick(tester, _hakimasu);
    expect(filledIn(tester), 'はきます');

    // The other question kept its own answer.
    await next(tester);
    expect(filledIn(tester), '着ます');
    await pick(tester, _unknown);
    expect(filledIn(tester), '___');
  });

  testWidgets('uses the same header as the other screens', (tester) async {
    await openQuestions(tester);
    expect(find.byType(AppBar), findsNothing);
    expect(find.widgetWithText(NaPageHeader, 'Coach'), findsOneWidget);
  });

  testWidgets('going back to the intro keeps the answer', (tester) async {
    await openQuestions(tester);
    await pick(tester, _kimasu);
    await previous(tester);
    expect(find.byType(CoachQuestionPage), findsNothing);

    await next(tester);
    expect(filledIn(tester), '着ます');
    await pick(tester, _hakimasu);
    expect(filledIn(tester), 'はきます');
  });

  testWidgets('posts every answer with its abilities and shows the feedback',
      (tester) async {
    await openQuestions(tester);
    for (final choice in [_kimasu, _hakimasu]) {
      await pick(tester, choice);
      await next(tester);
    }
    await pick(tester, _unknown);
    await tester.tap(find.text('Next'));
    // The loading icon pulses until the answer is there.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    await tester.pumpAndSettle();

    expect(posted.single['App'], 'nalelu');
    expect(posted.single['TargetLanguage'], 'JP');
    final results = posted.single['Results'] as List<dynamic>;
    expect([
      for (final result in results.cast<Map<String, dynamic>>())
        (result['GivenAnswer'], '${result['TestedAbilities']}'),
    ], [
      ('着ます', '[particle_o_object]'),
      ('はきます', '[particle_o_object]'),
      ('unknown', '[particle_o_object]'),
    ]);
    expect(find.text('Your coach says'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
