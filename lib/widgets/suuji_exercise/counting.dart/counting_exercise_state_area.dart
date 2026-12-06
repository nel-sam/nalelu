import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/universal_text_input.dart';

class CountingExerciseStateArea extends StatelessWidget {
  const CountingExerciseStateArea({
    super.key,
    required this.state,
    required this.canGoPrevious,
    required this.onPrevious,
    required this.onClear,
    required this.onNext,
    required this.onAnswerChanged,
    required this.onHintUsed,
  });

  final CountExerciseState state;
  final bool canGoPrevious;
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hintedColor = theme.extension<NaleluThemeColors>()?.hintedCorrect ??
        colorScheme.secondary;
    final status = universalTextInputStatus(
      value: state.userInput,
      correctValues: state.correctAnswers,
    );
    final isCorrect =
        status == UniversalTextInputStatus.correct && !state.usedHint;
    final isCorrectPrefix = status == UniversalTextInputStatus.correctPrefix;
    final isHinted = state.usedHint;
    final borderColor = isHinted
        ? hintedColor
        : isCorrect || isCorrectPrefix
            ? colorScheme.tertiary
            : colorScheme.primary;
    final enteredDotColor = isHinted ? hintedColor : colorScheme.primary;

    return TickerMode(
      enabled: !MediaQuery.of(context).disableAnimations,
      child: Container(
        key: const ValueKey('counting-answer-entry'),
        constraints: const BoxConstraints(minHeight: 56),
        decoration: BoxDecoration(
          color:
              isCorrect ? colorScheme.tertiaryContainer : colorScheme.surface,
          border: Border.all(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: NaUniversalTextInputWrapper(
          value: state.userInput,
          correctValues: state.correctAnswers,
          onChanged: onAnswerChanged,
          onHintUsed: onHintUsed,
          hintLabel: NA.t('kanjiToHiragana'),
          showMaxLength: false,
          showHintString: false,
          correctColor: isHinted ? hintedColor : colorScheme.tertiary,
          correctPrefixColor: isHinted ? hintedColor : colorScheme.tertiary,
          colorCursorOnCorrectPrefix: isHinted,
          neutralizeIncorrect: state.usedHint,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
          ),
          decoration: const InputDecoration(
            border: InputBorder.none,
            contentPadding: EdgeInsets.symmetric(horizontal: 6),
            isDense: true,
          ),
          leadingBuilder: (context, inputStatus, applyHint) {
            if (isCorrect) {
              return Padding(
                padding: const EdgeInsets.only(left: 8),
                child: RewardCheckBadge(
                  size: 32,
                  reduceMotion: MediaQuery.of(context).disableAnimations,
                  badgeColor: colorScheme.tertiary,
                  checkColor: colorScheme.onTertiary,
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Tooltip(
                message: NA.t('kanjiToHiragana'),
                child: IconButton(
                  onPressed: inputStatus == UniversalTextInputStatus.correct
                      ? null
                      : applyHint,
                  icon: Container(
                    key: const ValueKey('counting-hint-button-circle'),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.info_outline,
                      size: 18,
                      color: colorScheme.onPrimaryContainer,
                    ),
                  ),
                  constraints: const BoxConstraints.tightFor(
                    width: 40,
                    height: 40,
                  ),
                  padding: EdgeInsets.zero,
                ),
              ),
            );
          },
          trailingBuilder: (context, inputStatus) {
            final answeredCorrectly =
                inputStatus == UniversalTextInputStatus.correct &&
                    !state.usedHint;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ExcludeSemantics(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 4,
                  children: [
                    for (var index = 0;
                        index < state.expectedAnswer.runes.length;
                        index++)
                      Container(
                        key: ValueKey('counting-answer-dot-$index'),
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: answeredCorrectly
                              ? colorScheme.tertiary
                              : index < state.userInput.runes.length
                                  ? enteredDotColor
                                  : colorScheme.outlineVariant,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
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
          onPressed: () => _showInfo(context),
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

  Future<void> _showInfo(BuildContext context) {
    final text = StringBuffer(
      state.isSino ? NA.t('use_sino') : NA.t('use_native'),
    )..write(' ${state.label.toLowerCase()}: ${state.count}${state.counter}');
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(state.label),
        content: Text(text.toString()),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(MaterialLocalizations.of(context).okButtonLabel),
          ),
        ],
      ),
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
                Text(NA.t('next')),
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
