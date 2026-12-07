import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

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
          value: widget.state.userHour,
          correctValues: widget.state.correctHours,
          usedHint: widget.state.hourUsedHint,
          onChanged: widget.state.updateHour,
          onHintUsed: () => widget.state.hourUsedHint = true,
        ),
        const SizedBox(height: 10),
        _buildField(
          unit: '分',
          value: widget.state.userMin,
          correctValues: widget.state.correctMins,
          usedHint: widget.state.minuteUsedHint,
          onChanged: widget.state.updateMin,
          onHintUsed: () => widget.state.minuteUsedHint = true,
        ),
        const SizedBox(height: 10),
        _buildField(
          unit: '秒',
          value: widget.state.userSec,
          correctValues: widget.state.correctSecs,
          usedHint: widget.state.secondUsedHint,
          onChanged: widget.state.updateSec,
          onHintUsed: () => widget.state.secondUsedHint = true,
        ),
        const SizedBox(height: 18),
        _buildActions(context),
      ],
    );
  }

  Widget _buildField({
    required String unit,
    required String value,
    required List<String> correctValues,
    required bool usedHint,
    required ValueChanged<String> onChanged,
    required VoidCallback onHintUsed,
  }) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final hintedColor =
        theme.extension<NaleluThemeColors>()?.hintedCorrect ?? colors.secondary;
    return NaUniversalTextInputWrapper(
      key: ValueKey('jikan-field-$unit'),
      value: value,
      correctValues: correctValues.take(1).toList(),
      onChanged: (newValue) {
        onChanged(newValue);
        setState(() {});
        widget.onStateChanged?.call();
      },
      onHintUsed: () {
        onHintUsed();
        setState(() {});
      },
      onCorrect: () => setState(() {}),
      enableInteractiveSelection: false,
      usedHint: usedHint,
      neutralizeIncorrect: usedHint,
      showHintString: false,
      showMaxLength: false,
      showProgressDots: false,
      leadingAccessoryBuilder: (context, status, applyHint, usedHint) =>
          Padding(
        padding: const EdgeInsets.only(left: 8),
        child: Container(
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
        ),
      ),
      trailingAccessoryBuilder: (context, status, applyHint, usedHint) {
        final hasAnswer = correctValues.any((answer) => answer.isNotEmpty);
        final isComplete = status == UniversalTextInputStatus.correct;
        final isGold =
            usedHint || status == UniversalTextInputStatus.correctPrefix;
        return IconButton(
          onPressed: hasAnswer && !isComplete ? applyHint : null,
          tooltip: NA.t('hint'),
          constraints: const BoxConstraints.tightFor(width: 40, height: 40),
          padding: EdgeInsets.zero,
          icon: Container(
            width: 32,
            height: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color:
                  isGold ? colors.secondaryContainer : colors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.info_outline,
              size: 18,
              color: isGold ? hintedColor : colors.onPrimaryContainer,
            ),
          ),
        );
      },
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
