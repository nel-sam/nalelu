import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/doushi_exercise/verb_chart.dart';
import 'package:nalelu/widgets/shared/home_button_wrapper.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_button.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_menu.dart';
import 'package:provider/provider.dart';

class DoushiExercise extends StatefulWidget {
  const DoushiExercise({
    super.key,
    required this.verbShuffle,
    required this.selectedVerbs,
    this.store,
  });

  final bool verbShuffle;
  final List<Doushi> selectedVerbs;
  final DoushiStudyStore? store;

  @override
  State<DoushiExercise> createState() => _DoushiExerciseState();
}

class _DoushiExerciseState extends State<DoushiExercise> {
  late Future<DoushiStudyStore> _studyStoreFuture;

  @override
  void initState() {
    super.initState();
    final store = widget.store;
    _studyStoreFuture =
        store == null ? DoushiStudyStore.load() : Future.value(store);
  }

  void _retryLoadingProgress() {
    setState(() => _studyStoreFuture = DoushiStudyStore.load());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DoushiStudyStore>(
      future: _studyStoreFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) return _buildLoadError(context);
        final store = snapshot.data;
        if (store == null) {
          return Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                semanticsLabel: NA.t('loading'),
              ),
            ),
          );
        }

        return ChangeNotifierProvider<ExerciseNavNotifier>(
          create: (_) => ExerciseNavNotifier(
            exerciseType: ExerciseType.doushi,
            shuffle: widget.verbShuffle,
            selectedVerbs: widget.selectedVerbs,
          ),
          child: Builder(
            builder: (exerciseContext) => Scaffold(
              body: SafeArea(
                child: Consumer<ExerciseNavNotifier>(
                  builder: (context, navNotifier, child) {
                    final DoushiExerciseState state = navNotifier.getActive();
                    final infinitive = state.doushi.infinitive;
                    return DoushiExerciseStateArea(
                      key: ValueKey(infinitive),
                      state: state,
                      masteryCount: store.completedPracticeCount(infinitive),
                      isLastVerb: navNotifier.isLast,
                      onSeen: () => store.markSeen(infinitive),
                      onCompleted: () =>
                          store.recordCompletedPractice(infinitive),
                      onPrevious: navNotifier.setPrevious,
                      onClear: navNotifier.clearInput,
                      onNextVerb: () {
                        if (navNotifier.isLast) {
                          Navigator.of(exerciseContext).maybePop();
                        } else {
                          navNotifier.setNext();
                        }
                      },
                    );
                  },
                ),
              ),
              persistentFooterButtons: [
                NFooterMenu(
                  buttons: [
                    HomeButtonWrapper(),
                    NFooterButton(
                      text: NA.t('verbChart'),
                      icon: Icons.list,
                      onPressed: () {
                        final DoushiExerciseState state = exerciseContext
                            .read<ExerciseNavNotifier>()
                            .getActive();
                        Navigator.push(
                          exerciseContext,
                          MaterialPageRoute(
                            builder: (context) =>
                                VerbChart(doushi: state.doushi),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLoadError(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  NA.t('doushi_progress_load_error'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: _retryLoadingProgress,
                  child: Text(NA.t('retry')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
