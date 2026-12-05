import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/universal_text_input.dart';

class CountingAnswerEntry extends StatelessWidget {
  const CountingAnswerEntry({
    super.key,
    required this.answer,
    required this.correctAnswers,
    required this.value,
    required this.onChanged,
    required this.onHintUsed,
    required this.hintLabel,
    required this.usedHint,
  });

  final String answer;
  final List<String> correctAnswers;
  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback onHintUsed;
  final String hintLabel;
  final bool usedHint;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hintedColor = theme.extension<NaleluThemeColors>()?.hintedCorrect ??
        colorScheme.secondary;
    final status = universalTextInputStatus(
      value: value,
      correctValues: correctAnswers,
    );
    final isCorrect = status == UniversalTextInputStatus.correct && !usedHint;
    final isRightTrack = status == UniversalTextInputStatus.correctPrefix;
    final answerColor = usedHint || isRightTrack
        ? hintedColor
        : isCorrect
            ? colorScheme.tertiary
            : status == UniversalTextInputStatus.incorrect
                ? colorScheme.error
                : colorScheme.onSurface;
    final borderColor = usedHint || isRightTrack
        ? hintedColor
        : isCorrect
            ? colorScheme.tertiary
            : status == UniversalTextInputStatus.incorrect
                ? colorScheme.error
                : colorScheme.outlineVariant;

    return TickerMode(
      enabled: !MediaQuery.of(context).disableAnimations,
      child: Container(
        key: const ValueKey('counting-answer-entry'),
        constraints: const BoxConstraints(minHeight: 56),
        decoration: BoxDecoration(
          color: isCorrect
              ? colorScheme.tertiaryContainer
              : colorScheme.surfaceContainerLow,
          border: Border.all(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: NaUniversalTextInputWrapper(
          value: value,
          correctValues: correctAnswers,
          onChanged: onChanged,
          onHintUsed: onHintUsed,
          hintLabel: hintLabel,
          showMaxLength: false,
          showHintString: false,
          correctColor: usedHint ? hintedColor : colorScheme.tertiary,
          neutralizeIncorrect: usedHint,
          style: theme.textTheme.titleMedium?.copyWith(
            color: answerColor,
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

            final hintColor =
                usedHint || isRightTrack ? hintedColor : colorScheme.primary;
            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: Tooltip(
                message: hintLabel,
                child: IconButton(
                  onPressed: applyHint,
                  icon: Container(
                    key: const ValueKey('counting-hint-button-circle'),
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: usedHint || isRightTrack
                          ? colorScheme.secondaryContainer
                          : colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.info_outline,
                      size: 18,
                      color: hintColor,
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
            final enteredColor = usedHint || isRightTrack
                ? hintedColor
                : inputStatus == UniversalTextInputStatus.incorrect
                    ? colorScheme.error
                    : colorScheme.primary;
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: ExcludeSemantics(
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 4,
                  children: [
                    for (var index = 0; index < answer.runes.length; index++)
                      Container(
                        key: ValueKey('counting-answer-dot-$index'),
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: isCorrect
                              ? colorScheme.tertiary
                              : index < value.runes.length
                                  ? enteredColor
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
}
