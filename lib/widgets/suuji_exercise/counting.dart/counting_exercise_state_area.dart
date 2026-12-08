import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_coach_tip_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';

class CountingExerciseStateArea extends StatelessWidget {
  const CountingExerciseStateArea({
    super.key,
    required this.state,
    required this.canGoPrevious,
    required this.isLast,
    required this.onPrevious,
    required this.onClear,
    required this.onNext,
    required this.onAnswerChanged,
    required this.onHintUsed,
  });

  final CountExerciseState state;
  final bool canGoPrevious;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onClear;
  final VoidCallback onNext;
  final ValueChanged<String> onAnswerChanged;
  final VoidCallback onHintUsed;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildCategory(context),
        const SizedBox(height: 16),
        _buildQuestion(context),
        const SizedBox(height: 14),
        _buildAnswerEntry(context),
        const SizedBox(height: 18),
        _buildActions(context),
      ],
    );
  }

  Widget _buildAnswerEntry(BuildContext context) {
    return NaUniversalTextInputWrapper(
      key: const ValueKey('counting-answer-entry'),
      attempt: state.attempt,
      fieldKey: CountExerciseState.answerKey,
      value: state.userInput,
      correctValues: state.correctAnswers,
      onChanged: onAnswerChanged,
      onHintUsed: onHintUsed,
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
            final numberExamples = state.isSino
                ? const [
                    NCoachTipExample(number: '1', reading: 'いち'),
                    NCoachTipExample(number: '2', reading: 'に'),
                    NCoachTipExample(number: '3', reading: 'さん'),
                  ]
                : const [
                    NCoachTipExample(number: '1', reading: 'ひとつ'),
                    NCoachTipExample(number: '2', reading: 'ふたつ'),
                    NCoachTipExample(number: '3', reading: 'みっつ'),
                  ];
            showCoachTipSheet(
              context: context,
              coachLabel: NA.t('coachTip'),
              avatar: '師',
              title: state.label,
              description: description,
              examplesTitle: NA.t('sinoNumbersShort'),
              examples: numberExamples,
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
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 16),
      decoration: BoxDecoration(
        color: colorScheme.scrim.withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(30),
        border: Border(
          bottom: BorderSide(color: colorScheme.primary, width: 8),
        ),
      ),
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
                  color: colorScheme.secondary,
                  fontSize: 76,
                  height: 1,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(
                      color: colorScheme.secondary.withValues(alpha: 0.35),
                      blurRadius: 18,
                    ),
                  ],
                ),
              ),
              if (state.counter.isNotEmpty)
                Text(
                  state.counter,
                  style: theme.textTheme.headlineLarge?.copyWith(
                    color: colorScheme.primaryContainer,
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
              color: colorScheme.primaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Tooltip(
          message: NA.t('previous'),
          child: SizedBox(
            width: 52,
            height: 52,
            child: OutlinedButton(
              onPressed: canGoPrevious ? onPrevious : null,
              style: OutlinedButton.styleFrom(
                foregroundColor: colorScheme.primary,
                side: BorderSide(color: colorScheme.outlineVariant),
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
              ),
              child: const Icon(Icons.skip_previous),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton.tonalIcon(
            onPressed: onClear,
            icon: const Icon(Icons.refresh),
            label: Text(NA.t('clear')),
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.primaryContainer,
              foregroundColor: colorScheme.onPrimaryContainer,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: FilledButton(
            onPressed: onNext,
            style: FilledButton.styleFrom(
              backgroundColor: colorScheme.primary,
              foregroundColor: colorScheme.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    NA.t(isLast ? 'finish_session' : 'next'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
