import 'package:nalelu/lang_data/doushi.dart';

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
  final Set<String> hintedFormKeys = {};
  final Set<String> incorrectFormKeys = {};
  String activeFormKey = 'present_positive';
  bool completionHandled = false;

  bool get usedHint => hintedFormKeys.isNotEmpty;
  bool get hadIncorrectAnswer => incorrectFormKeys.isNotEmpty;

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

  void markIncorrectAnswer(String key) {
    incorrectFormKeys.add(key);
  }

  /// Clears the typed answers only. Hints, wrong answers and completion stay
  /// so clearing can't turn an assisted or imperfect run into a perfect one.
  void clear() {
    userInput.clear();
    activeFormKey = 'present_positive';
  }
}
