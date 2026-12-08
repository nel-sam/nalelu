import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';

typedef DoushiPracticeForm = ({
  String key,
  String tenseKey,
  bool isPositive,
  JWord answer,
});

class DoushiExerciseState {
  DoushiExerciseState({required this.doushi});

  final Doushi doushi;
  final Map<String, String> userInput = {};
  final AnswerAttempt attempt = AnswerAttempt();
  String activeFormKey = 'present_positive';

  List<DoushiPracticeForm> get forms {
    final forms = <DoushiPracticeForm>[];

    void addForm({
      required String key,
      required String tenseKey,
      required bool isPositive,
      required JWord answer,
    }) {
      if (answer.kanaWord.isEmpty) return;
      forms.add((
        key: key,
        tenseKey: tenseKey,
        isPositive: isPositive,
        answer: answer,
      ));
    }

    addForm(
      key: 'present_positive',
      tenseKey: 'present',
      isPositive: true,
      answer: doushi.casual.present,
    );
    addForm(
      key: 'present_negative',
      tenseKey: 'present',
      isPositive: false,
      answer: doushi.casual.negative,
    );
    addForm(
      key: 'past_positive',
      tenseKey: 'past',
      isPositive: true,
      answer: doushi.casual.pastSimple,
    );
    addForm(
      key: 'past_negative',
      tenseKey: 'past',
      isPositive: false,
      answer: doushi.casual.negativePast,
    );
    addForm(
      key: 'progressive_positive',
      tenseKey: 'presentProgressive',
      isPositive: true,
      answer: doushi.casual.presentProgressive,
    );
    addForm(
      key: 'progressive_negative',
      tenseKey: 'presentProgressive',
      isPositive: false,
      answer: doushi.casual.negativePresentProgressive,
    );
    addForm(
      key: 'te_positive',
      tenseKey: 'teform',
      isPositive: true,
      answer: doushi.casual.teForm,
    );
    addForm(
      key: 'te_negative',
      tenseKey: 'teform',
      isPositive: false,
      answer: doushi.casual.negativeTeForm,
    );

    return forms;
  }

  String getUserInput(String key) => userInput[key] ?? '';

  void updateUserInput(String key, String newValue) {
    userInput[key] = newValue;
  }

  List<String> correctValues(DoushiPracticeForm form) => {
        form.answer.kanaWord,
        form.answer.kanjiWord,
      }.where((value) => value.isNotEmpty).toList();

  AnswerField answerField(DoushiPracticeForm form) => (
        key: form.key,
        value: getUserInput(form.key),
        correctValues: correctValues(form),
      );

  List<AnswerField> get answerFields => forms.map(answerField).toList();

  /// Clears the typed answers only; [attempt] keeps its hints and wrong
  /// answers.
  void clear() {
    userInput.clear();
    activeFormKey = 'present_positive';
  }
}
