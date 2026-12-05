import 'package:material_ui/material_ui.dart';

import '../shared/na_universal_text_input_wrapper.dart';
import '../shared/reward_check_badge.dart';
import '../shared/universal_text_input.dart';

class KanjiAnswerEntry extends StatefulWidget {
  const KanjiAnswerEntry({
    super.key,
    required this.answer,
    required this.value,
    required this.onChanged,
    required this.onHintUsed,
    required this.hintLabel,
    this.usedHint = false,
    this.hintedCorrectColor,
    this.onHintedCorrectColor,
  });

  final String answer;
  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback onHintUsed;
  final String hintLabel;
  final bool usedHint;
  final Color? hintedCorrectColor;
  final Color? onHintedCorrectColor;

  @override
  State<KanjiAnswerEntry> createState() => _KanjiAnswerEntryState();
}

class _KanjiAnswerEntryState extends State<KanjiAnswerEntry> {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final status = universalTextInputStatus(
      value: widget.value,
      correctValues: [widget.answer],
    );
    final isCorrect = status == UniversalTextInputStatus.correct;
    final correctPrefix = status == UniversalTextInputStatus.correctPrefix;
    final expectedKanaCount = widget.answer.runes.length;
    final enteredKanaCount = widget.value.runes.length;
    final correctColor = widget.usedHint
        ? widget.hintedCorrectColor ?? colorScheme.secondary
        : colorScheme.tertiary;
    final correctBackground = widget.usedHint
        ? colorScheme.secondaryContainer
        : colorScheme.tertiaryContainer;
    final badgeCheckColor = widget.usedHint
        ? widget.onHintedCorrectColor ?? colorScheme.onSecondary
        : colorScheme.onTertiary;
    final enteredDotColor =
        widget.usedHint && correctPrefix ? correctColor : colorScheme.primary;

    return Container(
      key: const ValueKey('kanji-answer-entry'),
      constraints: const BoxConstraints(minHeight: 52),
      decoration: BoxDecoration(
        color: isCorrect ? correctBackground : colorScheme.surface,
        border: Border.all(
          color:
              isCorrect || correctPrefix ? correctColor : colorScheme.primary,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: NaUniversalTextInputWrapper(
        value: widget.value,
        correctValues: [widget.answer],
        onChanged: widget.onChanged,
        onHintUsed: widget.onHintUsed,
        hintLabel: widget.hintLabel,
        showMaxLength: false,
        showHintString: false,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w700,
        ),
        decoration: const InputDecoration(
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 6),
          isDense: true,
        ),
        correctColor: correctColor,
        colorCursorOnCorrectPrefix: widget.usedHint,
        leadingBuilder: (context, inputStatus, applyHint) {
          if (inputStatus == UniversalTextInputStatus.correct) {
            return Padding(
              padding: const EdgeInsets.only(left: 8),
              child: RewardCheckBadge(
                size: 32,
                reduceMotion: MediaQuery.of(context).disableAnimations,
                badgeColor: correctColor,
                checkColor: badgeCheckColor,
              ),
            );
          }
          return Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Tooltip(
              message: widget.hintLabel,
              child: IconButton(
                onPressed: applyHint,
                icon: Container(
                  key: const ValueKey('kanji-hint-button-circle'),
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
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: ExcludeSemantics(
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: 4,
                children: [
                  for (var index = 0; index < expectedKanaCount; index++)
                    Container(
                      key: ValueKey('kanji-answer-dot-$index'),
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: inputStatus == UniversalTextInputStatus.correct
                            ? correctColor
                            : index < enteredKanaCount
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
    );
  }
}
