import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

import '../shared/na_universal_text_input_wrapper.dart';
import '../shared/nrs_flutter_lib/reward_check_badge.dart';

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
      ),
    );
  }
}
