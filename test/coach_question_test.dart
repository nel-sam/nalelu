import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/lang_data/tested_ability.dart';
import 'package:nalelu/widgets/coach/coach.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

void main() {
  test('every bundled question is well formed', () {
    final abilities = {for (final ability in TestedAbility.values) ability.id};
    expect(abilities.length, TestedAbility.values.length);
    final bank =
        NChoiceQuestion.parseList(File(Coach.questionAsset).readAsStringSync());
    expect(bank.length, 100);
    expect(bank.map((q) => q.id).toSet().length, bank.length);
    expect(bank.map((q) => q.question).toSet().length, bank.length);
    for (final q in bank) {
      expect(NChoiceQuestion.blank.allMatches(q.question).length, 1,
          reason: q.question);
      // The API expects 6 choices with "unknown" last, added by the Coach.
      expect(q.choices.toSet().length, 5, reason: q.question);
      expect(q.correctAnswerIndex, inInclusiveRange(0, 4), reason: q.question);
      // None for the vocabulary questions.
      expect(abilities, containsAll(q.testedAbilities), reason: q.question);
    }
  });
}
