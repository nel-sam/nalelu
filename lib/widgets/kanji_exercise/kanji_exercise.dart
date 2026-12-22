import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_tap_to_answer.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise_state_area.dart';
import 'package:nalelu/state/study/study_tuning.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:provider/provider.dart';

class KanjiExercise extends StatefulWidget {
  const KanjiExercise({
    super.key,
    required this.studyItems,
    required this.store,
  });

  final List<KanjiStudyItem> studyItems;
  final KanjiStudyStore store;

  @override
  State<KanjiExercise> createState() => _KanjiExerciseState();
}

class _KanjiExerciseState extends State<KanjiExercise> {
  /// Read once, so tuning that arrives mid-session waits for the next one.
  final StudyMix _mix = studyMixFor(StudyExercise.kanji);

  KanjiStudyStore get store => widget.store;

  @override
  Widget build(BuildContext context) {
    return // A tap closes the keyboard, or opens the answer while it's closed.
        NTapToAnswer(
      child: Scaffold(
        body: SafeArea(
          child: ChangeNotifierProvider<ExerciseNavNotifier>(
            create: (context) => ExerciseNavNotifier(
              exerciseType: ExerciseType.kanji,
              kanjiStudyItems: widget.studyItems,
            ),
            child: Consumer<ExerciseNavNotifier>(
              builder: (context, navNotifier, child) {
                final state = navNotifier.getActive() as KanjiExerciseState;
                return KanjiExerciseStateArea(
                  key: ValueKey('${state.level.name}:${state.kanji.kanji}'),
                  state: state,
                  currentIndex: navNotifier.currentIndex,
                  itemCount: navNotifier.itemCount,
                  masteryCount: store.completedPracticeCount(
                    state.level,
                    state.kanji.kanji,
                  ),
                  isLastKanji: navNotifier.isLast,
                  onResult: (result) => store.recordResult(
                    state.level,
                    state.kanji.kanji,
                    result,
                    mix: _mix,
                  ),
                  onPrevious: navNotifier.setPrevious,
                  onNext: navNotifier.setNext,
                  onNextKanji: () {
                    if (navNotifier.isLast) {
                      Navigator.of(context).pop();
                    } else {
                      navNotifier.setNext();
                    }
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
