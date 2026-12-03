import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/widgets/kanji.dart';

class KanjiGenerator {
  final List<KanjiStudyItem> bank;

  KanjiGenerator(List<KanjiStudyItem> selectedItems)
      : bank = selectedItems.map(_shufflePhraseAnswers).toList();

  KanjiExerciseState createExercise(int index) {
    final item = bank[index];
    return KanjiExerciseState(level: item.level, kanji: item.kanji);
  }

  static KanjiStudyItem _shufflePhraseAnswers(KanjiStudyItem item) {
    final phraseAnswers = [...item.kanji.phraseAnswers]..shuffle();
    return KanjiStudyItem(
      level: item.level,
      kanji: Kanji(
        translation: item.kanji.translation,
        kanji: item.kanji.kanji,
        onYomi: item.kanji.onYomi,
        kunYomi: item.kanji.kunYomi,
        phraseAnswers: phraseAnswers,
      ),
    );
  }
}
