import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/kanji/kanji_notifier.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise_state_area.dart';
import 'package:nalelu/widgets/shared/nav_header_wrapper.dart';
import 'package:nrs_flutter_lib/nrs_flutter_lib.dart';
import 'package:provider/provider.dart';

class KanjiExercise extends StatelessWidget {
  final List<KanjiStudyItem> studyItems;
  final KanjiStudyStore store;

  const KanjiExercise({
    super.key,
    required this.studyItems,
    required this.store,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        appBar: Nrs.NrsAppBar(title: NA.t('kanji'), context: context),
        body: CustomScrollView(
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  ChangeNotifierProvider<ExerciseNavNotifier>(
                    create: (context) => ExerciseNavNotifier(
                      exerciseType: ExerciseType.kanji,
                      kanjiStudyItems: studyItems,
                    ),
                    child: Consumer<ExerciseNavNotifier>(
                      builder: (context, navNotifier, child) {
                        return Padding(
                          padding: EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              NavHeaderWrapper(navNotifier: navNotifier),
                              ChangeNotifierProvider<KanjiNotifier>(
                                create: (context) =>
                                    KanjiNotifier(navNotifier.getActive),
                                child: Consumer<KanjiNotifier>(
                                  builder: (context, kanjiNotifier, child) {
                                    final state = kanjiNotifier.getActive();
                                    return KanjiExerciseStateArea(
                                      key: ValueKey(
                                        '${state.level.name}:${state.kanji.kanji}',
                                      ),
                                      state: state,
                                      onCompleted: () =>
                                          store.recordCompletedPractice(
                                        state.level,
                                        state.kanji.kanji,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
