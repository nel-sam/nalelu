import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';

class DoushiGenerator {
  late List<Doushi> bank;

  /// [selectedVerbs] in session order, as the study selector put them.
  DoushiGenerator(List<Doushi> selectedVerbs) {
    bank = selectedVerbs.isEmpty ? bank : [...selectedVerbs];
  }

  DoushiExerciseState createExercise(int index) {
    return DoushiExerciseState(doushi: bank[index]);
  }
}
