import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';

class JikanExerciseStateArea extends StatefulWidget {
  const JikanExerciseStateArea({
    super.key,
    required this.state,
    required this.canGoPrevious,
    required this.onPrevious,
    required this.onClear,
    required this.onNext,
    this.onStateChanged,
  });

  final JikanExerciseState state;
  final bool canGoPrevious;
  final VoidCallback onPrevious;
  final VoidCallback onClear;
  final VoidCallback onNext;
  final VoidCallback? onStateChanged;

  @override
  State<JikanExerciseStateArea> createState() => _JikanExerciseStateAreaState();
}

class _JikanExerciseStateAreaState extends State<JikanExerciseStateArea> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildField(
          unit: '時',
          field: widget.state.hourField,
          onChanged: widget.state.updateHour,
        ),
        const SizedBox(height: 10),
        _buildField(
          unit: '分',
          field: widget.state.minuteField,
          onChanged: widget.state.updateMin,
        ),
        const SizedBox(height: 10),
        _buildField(
          unit: '秒',
          field: widget.state.secondField,
          onChanged: widget.state.updateSec,
        ),
        const SizedBox(height: 18),
        _buildActions(context),
      ],
    );
  }

  Widget _buildField({
    required String unit,
    required AnswerField field,
    required ValueChanged<String> onChanged,
  }) {
    return Row(
      key: ValueKey('jikan-field-$unit'),
      children: [
        Expanded(
          child: NaUniversalTextInputWrapper(
            attempt: widget.state.attempt,
            fieldKey: field.key,
            value: field.value,
            correctValues: field.correctValues,
            onChanged: (newValue) {
              onChanged(newValue);
              setState(() {});
              widget.onStateChanged?.call();
            },
            onHintUsed: () => setState(() {}),
            onCorrect: () => setState(() {}),
            showProgressDots: false,
          ),
        ),
        const SizedBox(width: 10),
        _buildUnitBadge(unit),
      ],
    );
  }

  Widget _buildUnitBadge(String unit) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(
        unit,
        style: theme.textTheme.titleMedium?.copyWith(
          color: colors.onPrimaryContainer,
          fontWeight: FontWeight.w900,
        ),
      ),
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
                    NA.t('next'),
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
