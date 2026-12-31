import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/coach/choice_question_furigana.dart';
import 'package:nalelu/services/coach_result.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

NChoiceQuestion _question(String sentence, List<String> choices) =>
    NChoiceQuestion(
      id: 'q001',
      question: sentence,
      correctAnswerIndex: 0,
      choices: choices,
      testedAbilities: const [],
    ).withUnknownChoice();

String _text(List<FuriText> parts) => parts.map((part) => part.text).join();

String _emphasized(List<FuriText> parts) =>
    _text(parts.where((part) => part.emphasize).toList());

void main() {
  const shirt = '(朝:あさ)、シャツを___。';
  const shirtChoices = ['(着:き)ます', 'はきます', '(食:た)べ(物:もの)'];

  group('furiSentenceWith', () {
    test('keeps the blank when nothing is selected', () {
      final question = _question(shirt, shirtChoices);
      expect(_text(question.furiSentenceWith(null)), '朝、シャツを___。');
      expect(_emphasized(question.furiSentenceWith(null)), isEmpty);
    });

    test('keeps the blank for "I don\'t know"', () {
      final question = _question(shirt, shirtChoices);
      expect(question.isUnknownChoice(3), isTrue);
      expect(_text(question.furiSentenceWith(3)), '朝、シャツを___。');
      expect(_emphasized(question.furiSentenceWith(3)), isEmpty);
    });

    test('fills in answers of one, two and three parts', () {
      final question = _question(shirt, shirtChoices);
      expect(_text(question.furiSentenceWith(1)), '朝、シャツをはきます。');
      expect(_text(question.furiSentenceWith(0)), '朝、シャツを着ます。');
      expect(_text(question.furiSentenceWith(2)), '朝、シャツを食べ物。');
    });

    test('emphasizes the answer only, and keeps every furigana', () {
      final sentence = _question(shirt, shirtChoices).furiSentenceWith(0);
      expect(_emphasized(sentence), '着ます');
      expect(
        [for (final part in sentence) (part.text, part.furigana)],
        containsAllInOrder([('朝', 'あさ'), ('着', 'き'), ('ます', '')]),
      );
    });

    test('fills a blank at the start and at the end', () {
      expect(
        _text(_question('___(行:い)きます。', ['(明日:あした)']).furiSentenceWith(0)),
        '明日行きます。',
      );
      expect(
        _text(_question('(靴:くつ)を___', ['(着:き)ます']).furiSentenceWith(0)),
        '靴を着ます',
      );
    });

    test('works when the answer is also elsewhere in the sentence', () {
      final sentence =
          _question('(私:わたし)は___は(私:わたし)です。', ['(私:わたし)']).furiSentenceWith(0);
      expect(_text(sentence), '私は私は私です。');
      expect(sentence.where((part) => part.emphasize), hasLength(1));
    });

    test('every order of selections leaves nothing behind', () {
      final question = _question(shirt, shirtChoices);
      const selections = [null, 0, 1, 2, 3];
      final expected = {
        for (final choice in selections)
          choice:
              _text(_question(shirt, shirtChoices).furiSentenceWith(choice)),
      };
      for (final first in selections) {
        for (final second in selections) {
          for (final third in selections) {
            question.furiSentenceWith(first);
            question.furiSentenceWith(second);
            expect(
              _text(question.furiSentenceWith(third)),
              expected[third],
              reason: '$first, $second, $third',
            );
          }
        }
      }
      expect(_text(question.furiSentenceWith(null)), '朝、シャツを___。');
    });
  });

  group('CoachAnswer.fromChoice', () {
    test('sends the filled sentence with the right and the given answer', () {
      final question = _question(shirt, shirtChoices);

      final right = CoachAnswer.fromChoice(question, 0);
      expect(right.question, '朝、シャツを着ます。');
      expect(right.isCorrect, isTrue);

      final wrong = CoachAnswer.fromChoice(question, 1);
      expect(wrong.question, '朝、シャツをはきます。');
      expect(wrong.correctAnswer, '着ます');
      expect(wrong.givenAnswer, 'はきます');
      expect(wrong.isCorrect, isFalse);
    });

    test('"I don\'t know" keeps the blank and is never correct', () {
      final answer = CoachAnswer.fromChoice(_question(shirt, shirtChoices), 3);
      expect(answer.question, '朝、シャツを___。');
      expect(answer.givenAnswer, NChoiceQuestion.unknownChoice);
      expect(answer.isCorrect, isFalse);
    });
  });

  test('every choice of every real question fills in cleanly', () {
    final questions = NChoiceQuestion.parseList(
      File('lib/lang_data/coach/question-data.json').readAsStringSync(),
    );
    expect(questions, isNotEmpty);
    for (final question in questions) {
      final blank = _text(question.furiSentenceWith(null));
      expect(NChoiceQuestion.blank.allMatches(blank), hasLength(1),
          reason: blank);
      for (var index = 0; index < question.choices.length; index++) {
        final choice = question.furiChoice(index);
        final sentence = question.furiSentenceWith(index);
        expect(
          _text(sentence),
          blank.replaceFirst(NChoiceQuestion.blank, _text(choice)),
        );
        expect(_emphasized(sentence), _text(choice));
      }
    }
  });
}
