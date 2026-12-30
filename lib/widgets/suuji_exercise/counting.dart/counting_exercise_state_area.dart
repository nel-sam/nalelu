import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nalelu/widgets/shared/pinned_actions_layout.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:nalelu/widgets/shared/coach_tip_numbers.dart';
import 'package:nalelu/widgets/shared/na_coach_tip_sheet.dart';

class CountingExerciseStateArea extends StatefulWidget {
  const CountingExerciseStateArea({
    super.key,
    required this.header,
    required this.state,
    required this.canGoPrevious,
    required this.isLast,
    required this.onPrevious,
    required this.onNext,
    required this.onAnswerChanged,
    required this.onHintUsed,
    this.chart,
  });

  final CountExerciseState state;
  final bool canGoPrevious;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final ValueChanged<String> onAnswerChanged;
  final VoidCallback onHintUsed;

  /// The chart button, for the button row; null while typing.
  final Widget? chart;

  /// What comes above the question and scrolls with it.
  final Widget header;

  @override
  State<CountingExerciseStateArea> createState() =>
      _CountingExerciseStateAreaState();
}

class _CountingExerciseStateAreaState extends State<CountingExerciseStateArea> {
  final _inputKey = GlobalKey<NUniversalTextInputState>();

  CountExerciseState get state => widget.state;

  @override
  Widget build(BuildContext context) {
    return PinnedActionsLayout(
      header: widget.header,
      question: Column(
        children: [
          _buildCategory(context),
          const SizedBox(height: 16),
          _buildQuestion(context),
          const SizedBox(height: 14),
          _buildAnswerEntry(context),
        ],
      ),
      actions: ExerciseActions(
        chart: widget.chart,
        onPrevious: widget.canGoPrevious ? widget.onPrevious : null,
        onHint: state.attempt.completionHandled
            ? null
            : () => _inputKey.currentState?.giveHint(),
        onNext: widget.onNext,
        nextLabel: NA.t(widget.isLast ? 'finish_session' : 'next'),
      ),
    );
  }

  Widget _buildAnswerEntry(BuildContext context) {
    return NaUniversalTextInputWrapper(
      key: const ValueKey('counting-answer-entry'),
      attempt: state.attempt,
      inputKey: _inputKey,
      fieldKey: CountExerciseState.answerKey,
      value: state.userInput,
      correctValues: state.correctAnswers,
      onChanged: widget.onAnswerChanged,
      onHintUsed: widget.onHintUsed,
      beckon: true,
    );
  }

  Widget _buildCategory(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Row(
      children: [
        Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Icon(state.icon, color: colorScheme.onPrimary, size: 26),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                NA.t('category').toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              Text(
                state.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w900,
                  height: 1.1,
                ),
              ),
              if (state.examples case final examples?)
                Text(
                  examples,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    height: 1.1,
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () {
            final countingGuidance = NA.t(
              state.isSino ? 'use_sino' : 'use_native',
              inserts: [state.label.toLowerCase()],
            );
            final examples = state.examples;
            final description = examples == null
                ? countingGuidance
                : '$countingGuidance\n\n'
                    '${NA.t('countExamples', inserts: [examples])}';
            showNaCoachTipSheet(
              context: context,
              title: state.label,
              description: description,
              numbers:
                  state.isSino ? CoachTipNumbers.sino : CoachTipNumbers.native,
            );
          },
          tooltip: NA.t('information'),
          style: IconButton.styleFrom(
            backgroundColor: colorScheme.primaryContainer,
            foregroundColor: colorScheme.onPrimaryContainer,
            fixedSize: const Size(44, 44),
          ),
          icon: const Icon(Icons.info_outline, size: 20),
        ),
      ],
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return NaHeroCard(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(
                state.count.toString(),
                style: theme.textTheme.displayLarge?.copyWith(
                  color: colorScheme.inversePrimary,
                  fontSize: 76,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(
                      color: colorScheme.inversePrimary.withValues(alpha: 0.35),
                      blurRadius: 18,
                    ),
                  ],
                ),
              ),
              if (state.counter.isNotEmpty)
                Text(
                  state.counter,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: colorScheme.onInverseSurface,
                    fontSize: 44,
                    height: 1,
                    fontWeight: FontWeight.w800,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            NA.t('write_reading_in_hiragana'),
            textAlign: TextAlign.center,
            style: theme.textTheme.labelLarge?.copyWith(
              color: colorScheme.onInverseSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}
