import 'dart:async';

import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nalelu/lang_data/tested_ability.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_tap_to_answer.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/state/suuji/number_results.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/coach_tip_numbers.dart';
import 'package:nalelu/widgets/shared/na_coach_tip_sheet.dart';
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
    // The chart gives Hint and Next room while the keyboard is open. This
    // context is above the Scaffold, so its MediaQuery includes the keyboard.
    final chart = MediaQuery.viewInsetsOf(context).bottom > 0
        ? null
        : NaChartButton(
            tooltip: NA.t('numberChart'),
            chart: (_) => const NumberChart(),
          );
    return // A tap closes the keyboard, or opens the answer while it's closed.
        NTapToAnswer(
      child: Scaffold(
        body: SafeArea(
          child: Consumer<ExerciseNavNotifier>(
            builder: (context, nav, child) {
              final state = nav.getActive();
              return JikanExerciseStateArea(
                header: Column(children: [
                  _buildHeader(context, nav),
                  const SizedBox(height: 12),
                  _buildProgress(context, nav),
                  const SizedBox(height: 18),
                  _buildInstruction(context),
                  const SizedBox(height: 14),
                  Clock(
                    time: '${state.hour}:${state.min}:${state.sec}',
                  ),
                  const SizedBox(height: 16),
                ]),
                chart: chart,
                key: ValueKey(
                  'jikan-state-${nav.currentIndex}',
                ),
                state: state,
                canGoPrevious: nav.currentIndex > 0,
                onPrevious: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  nav.setPrevious();
                },
                onNext: () => _goNext(state, nav),
                onStateChanged: () => _checkCompletion(
                  context,
                  nav,
                  state,
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  /// Once per question: when it's completed, or left with Next.
  void _saveResult(JikanExerciseState state) {
    final attempt = state.attempt;
    if (attempt.resultRecorded) return;
    attempt.resultRecorded = true;
    final results = <String, StudyResult>{};
    final abilities = <String, String>{};
    for (final (field, number, ability) in [
      (state.hourField, state.hour, TestedAbility.timeHour),
      (state.minuteField, state.min, TestedAbility.timeMinute),
      (state.secondField, state.sec, TestedAbility.timeSecond),
    ]) {
      final item = '${field.key}:${int.parse(number)}';
      results[item] = attempt.resultOf(field.key);
      abilities[item] = ability.id;
    }
    unawaited(timeResults.add(results, abilities: abilities));
  }

  /// Only Next counts as leaving a question; Previous is free.
  void _goNext(JikanExerciseState state, ExerciseNavNotifier nav) {
    state.attempt.leaveQuestion(state.answerFields);
    _saveResult(state);
    FocusManager.instance.primaryFocus?.unfocus();
    nav.setNext();
  }

  Future<void> _checkCompletion(
    BuildContext context,
    ExerciseNavNotifier nav,
    JikanExerciseState state,
  ) async {
    final attempt = state.attempt;
    if (!state.isAnswerComplete || attempt.completionHandled) return;
    attempt.completionHandled = true;
    _saveResult(state);

    await Future<void>.value();
    if (!context.mounted || !identical(nav.getActive(), state)) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: NA.t(switch (attempt.outcome) {
        NAttemptOutcome.hinted => 'jikan_hint_used_message',
        NAttemptOutcome.corrected => 'jikan_corrected_message',
        NAttemptOutcome.perfect => 'jikan_correct_message',
      }),
      actionLabel: NA.t(nav.isLast ? 'finish_session' : 'next'),
      usedHint: attempt.usedHint,
      answers: [
        NRewardAnswer(label: NA.t('hour'), answer: state.correctHours.first),
        NRewardAnswer(label: NA.t('minute'), answer: state.correctMins.first),
        NRewardAnswer(label: NA.t('second'), answer: state.correctSecs.first),
      ],
    );
    if (shouldContinue != true || !context.mounted) return;
    if (nav.isLast) {
      Navigator.of(context).maybePop();
    } else {
      _goNext(state, nav);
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
            NA.t('time'),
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
                  onPressed: () => showNaCoachTipSheet(
                    context: context,
                    title: NA.t('typeTheTime'),
                    description: NA.t('timeDesc'),
                    numbers: CoachTipNumbers.sino,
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
