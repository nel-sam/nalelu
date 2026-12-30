import 'dart:convert';
import 'dart:io';

import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/lang_data/particles/particle_course.dart';
import 'package:nrs_flutter_lib/presentation/n_presentation_deck_page.dart';
import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_item.dart';
import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_line.dart';
import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_part.dart';
import 'package:nrs_flutter_lib/spotlight/n_spotlight_lesson_page.dart';
import 'package:nrs_flutter_lib/spotlight/n_spotlight_patterns_page.dart';
import 'package:nrs_flutter_lib/spotlight/state/n_spotlight_answer.dart';
import 'package:nrs_flutter_lib/spotlight/state/n_spotlight_session.dart';
import 'package:nrs_flutter_lib/spotlight/state/n_spotlight_step.dart';
import 'package:nrs_flutter_lib/spotlight/state/n_spotlight_store.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_feedback.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_item_view.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_option.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_tap_line.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_path_stop.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_sentence.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_text.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_tiles.dart';
import 'package:nrs_flutter_lib/spotlight/widgets/n_spotlight_translation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _course = particleCourse;
final _language = _course.language;

Widget _app(
  Widget home, {
  ThemeData? theme,
  Locale locale = const Locale('en', 'US'),
}) =>
    MaterialApp(
      theme: theme ?? naleluLightTheme,
      locale: locale,
      supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: home,
    );

void _setScreen(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}

NSpotlightItemView _view(WidgetTester tester) =>
    tester.widget(find.byType(NSpotlightItemView));

/// Answers the exercise on screen, right or wrong, up to its feedback.
Future<void> _answer(WidgetTester tester, {required bool right}) async {
  final step = _view(tester).step;
  final answer = NSpotlightAnswer(step, _language);
  final item = step.item;
  Future<void> tap(Finder finder) async {
    await tester.ensureVisible(finder);
    await tester.pumpAndSettle();
    await tester.tap(finder);
    await tester.pumpAndSettle();
  }

  // Kanji have their readings above them, so it isn't one plain text.
  Finder text(String text) => find.byWidgetPredicate(
        (widget) => widget is NSpotlightText && widget.text == text,
      );
  Finder option(String label) =>
      find.ancestor(of: text(label), matching: find.byType(NSpotlightOption));
  switch (item.type) {
    case NSpotlightItemType.pick || NSpotlightItemType.form:
      for (final blank in answer.blanks) {
        final solution = answer.solution(blank);
        await tap(
          option(
            right
                ? solution
                : answer.options.firstWhere(
                    (option) =>
                        option != solution &&
                        (answer.picksForm ||
                            _language.isTopic(option) !=
                                _language.isTopic(solution) ||
                            item.options != null),
                  ),
          ),
        );
      }
    case NSpotlightItemType.tap || NSpotlightItemType.fix:
      final isFix = item.type == NSpotlightItemType.fix;
      bool isRight(NSpotlightPart part) => isFix ? part.isWrong : part.isTarget;
      final part = [for (final line in answer.lines) ...line.parts]
          .where((part) => part.isParticle == isFix)
          .firstWhere((part) => isRight(part) == right);
      // The same particle can be there more than once.
      final sameBefore = [for (final line in answer.lines) ...line.parts]
          .takeWhile((other) => other != part)
          .where(
            (other) =>
                (!isFix || other.isParticle) && other.shown == part.shown,
          )
          .length;
      await tap(
        find
            .descendant(
              of: find.byType(NSpotlightTapLine),
              matching: text(part.shown),
            )
            .at(sameBefore),
      );
      return;
    case NSpotlightItemType.question:
      await tap(option((right ? item.question : item.wrongQuestion) ?? ''));
    case NSpotlightItemType.build:
      final tiles = [
        for (final part in answer.tiles) part.text,
      ];
      for (final tile in right ? tiles : tiles.reversed.toList()) {
        await tap(
          find
              .descendant(
                of: find.byType(NSpotlightTiles),
                matching: text(tile),
              )
              .hitTestable()
              .last,
        );
      }
  }
  await tap(find.text('Check'));
}

Future<void> _tapText(WidgetTester tester, String text) async {
  await tester.tap(find.text(text));
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  group('content', () {
    test('every text exists in both languages, and none is left over', () {
      final item = _course.items;
      final slides = [for (final deck in _course.decks) ...deck.slides];
      final needed = {
        for (final i in item) ...{
          i.translationKey,
          if (i.hasSituation) i.situationKey,
        },
        for (final slide in slides) ...{
          slide.titleKey,
          slide.textKey,
          for (final bubble in slide.bubbles)
            if (bubble.line.isNotEmpty) bubble.translationKey,
        },
        for (final pattern in _course.patterns) ...{
          pattern.nameKey,
          pattern.hintKey,
          pattern.whyKey,
          pattern.insightKey,
        },
      };
      for (final locale in ['en_US', 'es_MX']) {
        final texts = jsonDecode(
          File('lib/i18n/$locale.json').readAsStringSync(),
        ) as Map<String, dynamic>;
        expect(needed.where((key) => !texts.containsKey(key)), isEmpty);
        for (final key in texts.keys.where((k) => k.startsWith('spotlight'))) {
          expect(texts[key], isNotEmpty, reason: key);
          // No placeholder of the generator, no praise.
          expect(texts[key], isNot(contains('{')), reason: key);
          expect(texts[key].toLowerCase(), isNot(contains('nice one')));
        }
      }
    });

    test('every kanji has a reading', () {
      final texts = [
        for (final item in _course.items) ...[
          for (final line in item.parse(_language))
            for (final part in line.parts) part.text,
          item.question ?? '',
          item.wrongQuestion ?? '',
          item.noun,
          item.cue,
        ],
        for (final deck in _course.decks)
          for (final slide in deck.slides)
            for (final bubble in slide.bubbles)
              for (final part
                  in NSpotlightLine.parse(bubble.line, _language).parts)
                part.text,
        for (final locale in ['en_US', 'es_MX'])
          for (final MapEntry(:key, :value) in (jsonDecode(
            File('lib/i18n/$locale.json').readAsStringSync(),
          ) as Map<String, dynamic>)
              .entries)
            if (key.startsWith('spotlight')) value as String,
      ];
      final kanji = {
        for (final text in texts)
          for (final match in RegExp('[一-龯々]+').allMatches(text)) match[0]!,
      };
      expect(kanji, isNotEmpty);
      expect(kanji.difference(_course.readings.keys.toSet()), isEmpty);
      expect(_course.readings.keys.toSet().difference(kanji), isEmpty);
    });

    test('the path goes level by level, one deck after the other', () {
      final levels = [for (final pattern in _course.patterns) pattern.level];
      expect(levels, [...levels]..sort());
      final decks = <String>[];
      for (final pattern in _course.patterns) {
        if (decks.lastOrNull != pattern.deck) decks.add(pattern.deck);
      }
      expect(decks.toSet(), hasLength(decks.length));
    });

    test('ids are unique and patterns have enough items', () {
      final ids = {for (final item in _course.items) item.id};
      expect(ids, hasLength(_course.items.length));
      for (final pattern in _course.patterns) {
        expect(
          _course.itemsOf(pattern).length,
          greaterThanOrEqualTo(5),
          reason: pattern.id,
        );
        expect(
          _course.deck(pattern.deck).slides.length,
          inInclusiveRange(3, 5),
        );
        expect(
          pattern.slide,
          lessThan(_course.deck(pattern.deck).slides.length),
        );
      }
    });

    test('every item has something said or going on before it', () {
      for (final item in _course.items) {
        // The form follows from the noun alone.
        if (item.type == NSpotlightItemType.form) continue;
        expect(
          item.hasSituation || item.question != null,
          isTrue,
          reason: item.id,
        );
      }
    });

    test('each type has what it needs', () {
      for (final item in _course.items) {
        final lines = item.parse(_language);
        final particles = [for (final line in lines) ...line.particles];
        expect(particles, isNotEmpty, reason: item.id);
        expect(
          particles.where((particle) => particle.isWrong).length,
          item.type == NSpotlightItemType.fix ? 1 : 0,
          reason: item.id,
        );
        switch (item.type) {
          case NSpotlightItemType.fix:
            expect(particles.length, greaterThan(1), reason: item.id);
          case NSpotlightItemType.tap:
            expect(
              lines.single.parts.where((part) => part.isTarget),
              hasLength(1),
            );
          case NSpotlightItemType.question:
            expect(item.wrongQuestion, isNotNull);
          case NSpotlightItemType.pick ||
                NSpotlightItemType.build ||
                NSpotlightItemType.form:
            break;
        }
        for (final particle in particles) {
          expect(
            item.options ?? [..._language.allForms, particle.text],
            contains(particle.text),
            reason: item.id,
          );
        }
      }
    });

    test('every pattern has a noun that also takes the other particle', () {
      final nouns = {for (final item in _course.items) item.noun};
      // The nouns before the particles of an item, with their particle.
      Iterable<(String, String)> marked(NSpotlightItem item) sync* {
        for (final line in item.parse(_language)) {
          for (final (index, part) in line.parts.indexed) {
            if (!part.isParticle || index == 0) continue;
            final before = line.parts[index - 1].text;
            for (final noun in nouns.where(before.endsWith)) {
              yield (noun, part.text);
            }
          }
        }
      }

      final roles = <String, Set<bool>>{};
      for (final item in _course.items) {
        for (final (noun, particle) in marked(item)) {
          (roles[noun] ??= {}).add(_language.isTopic(particle));
        }
      }
      for (final pattern in _course.patterns) {
        if (pattern.id.startsWith('KR_')) continue;
        expect(
          _course
              .itemsOf(pattern)
              .expand(marked)
              .any((pair) => roles[pair.$1]?.length == 2),
          isTrue,
          reason: pattern.id,
        );
      }
    });
  });

  testWidgets('a whole first lesson, with one miss', (tester) async {
    _setScreen(tester, const Size(402, 874));
    await tester.pumpWidget(
      _app(const NSpotlightPatternsPage(course: _course)),
    );
    await tester.pumpAndSettle();
    expect(find.text('START HERE'), findsOneWidget);
    await _tapText(tester, 'Start');

    // Learn: the slides, with the arrow.
    expect(find.byType(NPresentationDeckPage), findsOneWidget);
    expect(find.text('Picture a stage'), findsOneWidget);
    // The translation is under the word, not beside it.
    expect(
      tester.getTopLeft(find.text('my friend')).dy,
      greaterThanOrEqualTo(
        tester.getBottomLeft(find.byType(NSpotlightSentence)).dy,
      ),
    );
    for (var slide = 1; slide < 5; slide++) {
      await tester.tap(find.byIcon(Icons.arrow_forward));
      await tester.pumpAndSettle();
    }
    expect(find.text('Old news, new news'), findsOneWidget);
    await _tapText(tester, 'Try it');

    // Try: a wrong tap is explained and can be repaired.
    expect(find.text('TRY'), findsOneWidget);
    expect(find.byType(NSpotlightTranslation), findsOneWidget);
    await _answer(tester, right: false);
    expect(find.textContaining('Look for the new information'), findsOneWidget);
    await _answer(tester, right: true);
    expect(find.text('Yes, that is the new information'), findsOneWidget);
    await _tapText(tester, 'Next');
    while (_view(tester).step.stage == NSpotlightStage.tryIt) {
      expect(find.text('Hint used'), findsOneWidget);
      await _answer(tester, right: true);
      await _tapText(tester, 'Next');
    }

    // Test: no hints. The miss shows why, and comes back at the end.
    final missed = _view(tester).step.item;
    var count = 0;
    while (find.byType(NSpotlightItemView).evaluate().isNotEmpty) {
      expect(find.text('DRILL'), findsOneWidget);
      expect(find.textContaining('Hint'), findsNothing);
      expect(find.byType(NSpotlightTranslation), findsNothing);
      count++;
      if (count == 7) expect(_view(tester).step.item, missed);
      await _answer(tester, right: count != 1);
      if (count == 1) {
        expect(find.text('Not quite'), findsOneWidget);
        await _tapText(tester, 'Why?');
        expect(find.byType(NPresentationDeckPage), findsOneWidget);
        await _tapText(tester, 'Done');
      }
      await _tapText(tester, 'Next');
    }
    expect(count, 7);

    // Back on the patterns, which count the test and not the guided part.
    expect(find.text('Your path'), findsOneWidget);
    final store = await NSpotlightStore.load();
    final answers = [
      for (final pattern in _course.patterns)
        if (pattern.id != _language.formPattern) ...store.results(pattern),
    ];
    expect(answers.length, 6);
    expect(answers.where((correct) => !correct), hasLength(1));
    expect(store.wasMissed(missed.id), isFalse);
  });

  testWidgets('closing the slides leaves the same on a still page',
      (tester) async {
    _setScreen(tester, const Size(402, 874));
    await tester.pumpWidget(
      _app(const NSpotlightPatternsPage(course: _course)),
    );
    await tester.pumpAndSettle();
    await _tapText(tester, 'Start');
    await tester.tap(find.byTooltip('Close'));
    await tester.pumpAndSettle();
    expect(find.text('Who is in the spotlight?'), findsOneWidget);
    await _tapText(tester, 'Next');
    expect(find.text('The question decides'), findsOneWidget);
    await _tapText(tester, 'I know this');
    expect(find.text('TRY'), findsOneWidget);
    final store = await NSpotlightStore.load();
    expect(store.needsTeaching('spotlight'), isFalse);
  });

  testWidgets('the path leads to the stop to do now', (tester) async {
    _setScreen(tester, const Size(402, 874));
    NSpotlightPathStop current() => tester
        .widgetList<NSpotlightPathStop>(find.byType(NSpotlightPathStop))
        .singleWhere((stop) => stop.currentLabel != null);
    Future<void> open() async {
      await tester.pumpWidget(
        _app(NSpotlightPatternsPage(key: UniqueKey(), course: _course)),
      );
      await tester.pumpAndSettle();
    }

    await open();
    expect(
      tester
          .widgetList<NSpotlightPathStop>(find.byType(NSpotlightPathStop))
          .map((stop) => stop.pattern),
      _course.patterns,
    );
    expect(current().pattern, _course.patterns.first);
    for (final sign in ['The basics', 'Everyday uses', 'Finer points']) {
      expect(find.text(sign), findsOneWidget);
    }

    // The basics are solid: on to the first everyday use, scrolled into view.
    final store = await NSpotlightStore.load();
    final basics = _course.patterns.where((pattern) => pattern.level == 1);
    for (final pattern in basics) {
      for (var i = 0; i < 3; i++) {
        await store.record(_course, {pattern.id: true});
      }
    }
    await open();
    expect(current().pattern, _course.patterns[basics.length]);
    expect(find.text('UP NEXT').hitTestable(), findsOneWidget);

    // A weak spot comes first, and its stop does what the button does.
    final weak = _course.patterns[1];
    for (var i = 0; i < 3; i++) {
      await store.record(_course, {weak.id: false});
    }
    await store.markKnown(weak.deck);
    await open();
    expect(current().pattern, weak);
    expect(find.text('Practice this'), findsOneWidget);
    await tester.tap(find.text('PRACTICE'));
    await tester.pumpAndSettle();
    expect(_view(tester).step.item.practices(weak.id), isTrue);
  });

  testWidgets('a hint in practice counts as not correct', (tester) async {
    _setScreen(tester, const Size(402, 874));
    final store = await NSpotlightStore.load();
    await store.markKnown('spotlight');
    final pattern = _course.pattern('TOPIC_INTRO');
    await tester.pumpWidget(
      _app(
        NSpotlightLessonPage(
          course: _course,
          store: store,
          session: NSpotlightSession.practice(_course, store, pattern),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _tapText(tester, 'Hint');
    expect(find.text('Hint used'), findsOneWidget);
    await _answer(tester, right: true);
    expect(find.text('Correct'), findsOneWidget);
    expect(store.results(pattern), [false]);
  });

  testWidgets('the speaker says the whole sentence', (tester) async {
    _setScreen(tester, const Size(402, 874));
    final said = <Object?>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      const MethodChannel('com.nrsdev.nalelu/speech'),
      (call) async {
        said.add(call.arguments);
        return null;
      },
    );
    final item = _course.items.first;
    await tester.pumpWidget(
      _app(
        NSpotlightLessonPage(
          course: _course,
          store: await NSpotlightStore.load(),
          session: NSpotlightSession.single(
            NSpotlightItemStep(NSpotlightStage.test, item),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await _answer(tester, right: true);
    await tester.tap(find.byTooltip('Listen'));
    expect(said, [item.parse(_language).single.text]);
  });

  for (final (name, size, locale, theme, textScale) in [
    ('a small phone', const Size(320, 568), 'es', naleluLightTheme, 1.0),
    ('large text', const Size(402, 874), 'en', naleluDarkTheme, 2.0),
  ]) {
    testWidgets('every item and slide fits on $name', (tester) async {
      _setScreen(tester, size);
      tester.platformDispatcher.textScaleFactorTestValue = textScale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final store = await NSpotlightStore.load();
      final language =
          locale == 'es' ? const Locale('es', 'MX') : const Locale('en', 'US');
      await tester.pumpWidget(
        _app(
          const NSpotlightPatternsPage(course: _course),
          theme: theme,
          locale: language,
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
      for (final item in _course.items) {
        await tester.pumpWidget(
          _app(
            NSpotlightLessonPage(
              key: ValueKey(item.id),
              course: _course,
              store: store,
              session: NSpotlightSession.single(
                NSpotlightItemStep(
                  NSpotlightStage.tryIt,
                  item,
                  hint: NSpotlightHint.shown,
                  isGuided: true,
                ),
              ),
            ),
            theme: theme,
            locale: language,
          ),
        );
        await tester.pump();
        expect(tester.takeException(), isNull, reason: item.id);
      }
      for (final deck in _course.decks) {
        await tester.pumpWidget(
          _app(
            NSpotlightLessonPage(
              key: ValueKey(deck.id),
              course: _course,
              store: store,
              session: NSpotlightSession.single(NSpotlightLearnStep(deck, 0)),
            ),
            theme: theme,
            locale: language,
          ),
        );
        await tester.pumpAndSettle();
        for (final _ in deck.slides.skip(1)) {
          await tester.tap(find.byIcon(Icons.arrow_forward));
          await tester.pumpAndSettle();
          expect(tester.takeException(), isNull, reason: deck.id);
        }
        await tester.tap(find.byIcon(Icons.close));
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: deck.id);
      }
    });
  }

  testWidgets('every item can be answered, right and wrong', (tester) async {
    _setScreen(tester, const Size(402, 874));
    final store = await NSpotlightStore.load();
    for (final item in _course.items) {
      for (final right in [true, false]) {
        await tester.pumpWidget(
          _app(
            NSpotlightLessonPage(
              key: ValueKey((item.id, right)),
              course: _course,
              store: store,
              session: NSpotlightSession.single(
                NSpotlightItemStep(NSpotlightStage.test, item),
              ),
            ),
          ),
        );
        await tester.pumpAndSettle();
        await _answer(tester, right: right);
        final feedback =
            tester.widget<NSpotlightFeedback>(find.byType(NSpotlightFeedback));
        expect(feedback.isCorrect, right, reason: item.id);
        expect(feedback.reason, isNot(contains('%s')), reason: item.id);
        expect(find.text('Next'), findsOneWidget);
        expect(tester.takeException(), isNull, reason: item.id);
      }
    }
  });
}
