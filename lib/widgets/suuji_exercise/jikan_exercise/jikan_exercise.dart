import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_coach_tip_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/clock.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/jikan_exercise_state_area.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nalelu/widgets/shared/na_chart_button.dart';
import 'package:provider/provider.dart';

class JikanExercise extends StatelessWidget {
  const JikanExercise({super.key});

  static const itemCount = 10;

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ExerciseNavNotifier(
        exerciseType: ExerciseType.jikan,
        maxExerciseCount: itemCount - 1,
      ),
      child: const _JikanExerciseScreen(),
    );
  }
}

class _JikanExerciseScreen extends StatelessWidget {
  const _JikanExerciseScreen();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: Consumer<ExerciseNavNotifier>(
                  builder: (context, nav, child) {
                    final state = nav.getActive();
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(24, 8, 24, 0),
                      child: Column(
                        children: [
                          _buildHeader(context, nav),
                          const SizedBox(height: 12),
                          _buildProgress(context, nav),
                          const SizedBox(height: 18),
                          _buildInstruction(context),
                          Expanded(
                            child: SingleChildScrollView(
                              padding: const EdgeInsets.only(
                                top: 14,
                                bottom: 16,
                              ),
                              child: Column(
                                children: [
                                  Clock(
                                    time:
                                        '${state.hour}:${state.min}:${state.sec}',
                                  ),
                                  const SizedBox(height: 16),
                                  JikanExerciseStateArea(
                                    key: ValueKey(
                                      'jikan-state-${nav.currentIndex}',
                                    ),
                                    state: state,
                                    canGoPrevious: nav.currentIndex > 0,
                                    onPrevious: () =>
                                        _changeQuestion(state, nav.setPrevious),
                                    onClear: () {
                                      FocusManager.instance.primaryFocus
                                          ?.unfocus();
                                      nav.clearInput();
                                    },
                                    onNext: () =>
                                        _changeQuestion(state, nav.setNext),
                                    onStateChanged: () => _checkCompletion(
                                      context,
                                      nav,
                                      state,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 10),
                child: NaChartButton(
                  text: NA.t('numberChart'),
                  chart: (_) => const NumberChart(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _changeQuestion(JikanExerciseState state, VoidCallback change) {
    state.attempt.leaveQuestion(state.answerFields);
    FocusManager.instance.primaryFocus?.unfocus();
    change();
  }

  Future<void> _checkCompletion(
    BuildContext context,
    ExerciseNavNotifier nav,
    JikanExerciseState state,
  ) async {
    final attempt = state.attempt;
    if (!state.isAnswerComplete || attempt.completionHandled) return;
    attempt.completionHandled = true;

    await Future<void>.value();
    if (!context.mounted || !identical(nav.getActive(), state)) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: NA.t(switch (attempt.outcome) {
        AttemptOutcome.hinted => 'jikan_hint_used_message',
        AttemptOutcome.corrected => 'jikan_corrected_message',
        AttemptOutcome.perfect => 'jikan_correct_message',
      }),
      actionLabel: NA.t(nav.isLast ? 'finish_session' : 'next'),
      usedHint: attempt.usedHint,
    );
    if (shouldContinue != true || !context.mounted) return;
    if (nav.isLast) {
      Navigator.of(context).maybePop();
    } else {
      _changeQuestion(state, nav.setNext);
    }
  }

  Widget _buildHeader(BuildContext context, ExerciseNavNotifier nav) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          color: colors.onSurface,
          constraints: const BoxConstraints.tightFor(width: 40, height: 48),
          padding: EdgeInsets.zero,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            NA.t('numbers'),
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            border: Border.all(color: colors.outlineVariant),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            '${nav.currentIndex + 1} / ${nav.itemCount}',
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgress(BuildContext context, ExerciseNavNotifier nav) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        for (var index = 0; index < nav.itemCount; index++)
          Expanded(
            child: Container(
              key: ValueKey('jikan-progress-$index'),
              height: 8,
              margin:
                  EdgeInsets.only(right: index == nav.itemCount - 1 ? 0 : 4),
              decoration: BoxDecoration(
                color: index <= nav.currentIndex
                    ? colors.secondary
                    : colors.outlineVariant,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInstruction(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            '師',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 10, 8, 10),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: colors.shadow.withValues(alpha: 0.08),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    NA.t('typeTheTime'),
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: colors.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton(
                  onPressed: () => showCoachTipSheet(
                    context: context,
                    coachLabel: NA.t('coachTip'),
                    avatar: '師',
                    title: NA.t('typeTheTime'),
                    description: NA.t('timeDesc'),
                    examplesTitle: NA.t('sinoNumbersShort'),
                    examples: const [
                      NCoachTipExample(number: '1', reading: 'いち'),
                      NCoachTipExample(number: '2', reading: 'に'),
                      NCoachTipExample(number: '3', reading: 'さん'),
                    ],
                    linkText: NA.t('seeNumberChart'),
                    onLinkPressed: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => const NumberChart(),
                        ),
                      );
                    },
                    dismissText: NA.t('gotIt'),
                  ),
                  tooltip: NA.t('information'),
                  icon: const Icon(Icons.info_outline),
                  color: colors.primary,
                  constraints:
                      const BoxConstraints.tightFor(width: 32, height: 32),
                  padding: EdgeInsets.zero,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
