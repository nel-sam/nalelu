import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/age/age_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';

class AgeExerciseStateArea extends StatefulWidget {
  final AgeExerciseState state;
  final bool canGoPrevious;
  final bool isLast;
  final VoidCallback onPrevious;
  final VoidCallback onClear;
  final VoidCallback onNext;
  final ValueChanged<String> onAnswerChanged;
  final VoidCallback onHintUsed;

  const AgeExerciseStateArea({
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

  @override
  State<AgeExerciseStateArea> createState() => _MyAgeExerciseStateAreaState();
}

class _MyAgeExerciseStateAreaState extends State<AgeExerciseStateArea> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        NaUniversalTextInputWrapper(
          key: const ValueKey('age-answer-entry'),
          attempt: widget.state.attempt,
          fieldKey: AgeExerciseState.answerKey,
          value: widget.state.userInput,
          correctValues: widget.state.correctAnswers,
          onChanged: (value) {
            widget.state.updateAge(value);
            widget.onAnswerChanged(value);
            setState(() {});
          },
          onHintUsed: () {
            widget.onHintUsed();
            setState(() {});
          },
          onCorrect: () => setState(() {}),
          scrollPadding: NaUniversalTextInputWrapper.revealActionsBelow,
        ),
        const SizedBox(height: 18),
        _buildActions(context),
      ],
    );
  }

  Widget _buildActions(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Tooltip(
          message: NA.t('previous'),
          child: SizedBox(
            width: 52,
            height: 52,
            child: OutlinedButton(
              onPressed: widget.canGoPrevious ? widget.onPrevious : null,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                side: BorderSide(color: colors.outlineVariant),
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
            onPressed: widget.onClear,
            icon: const Icon(Icons.refresh),
            label: Text(NA.t('clear')),
            style: FilledButton.styleFrom(
              backgroundColor: colors.primaryContainer,
              foregroundColor: colors.onPrimaryContainer,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          flex: 2,
          child: FilledButton(
            onPressed: widget.onNext,
            style: FilledButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    NA.t(widget.isLast ? 'finish_session' : 'next'),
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
