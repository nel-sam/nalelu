import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';

void main() {
  test('omits empty progressive forms from the practice grid', () {
    final verb = doushiBank.firstWhere((verb) => verb.infinitive == '居る');
    final state = DoushiExerciseState(doushi: verb);

    expect(state.forms, hasLength(6));
    expect(
      state.forms.any((form) => form.tenseKey == 'presentProgressive'),
      isFalse,
    );
  });

  test('keeps entered answers independently for each form', () {
    final verb = doushiBank.first;
    final state = DoushiExerciseState(doushi: verb);
    final firstForm = state.forms.first;
    final secondForm = state.forms[1];

    state.updateUserInput(firstForm.key, firstForm.answer.kanaWord);
    state.updateUserInput(secondForm.key, secondForm.answer.kanaWord);

    expect(state.getUserInput(firstForm.key), firstForm.answer.kanaWord);
    expect(state.getUserInput(secondForm.key), secondForm.answer.kanaWord);
  });
}
