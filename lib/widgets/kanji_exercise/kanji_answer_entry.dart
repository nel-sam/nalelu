import 'package:material_ui/material_ui.dart';

import 'kanji_check_badge.dart';

class KanjiAnswerEntry extends StatefulWidget {
  const KanjiAnswerEntry({
    super.key,
    required this.answer,
    required this.value,
    required this.onChanged,
    required this.onHint,
    required this.hintLabel,
    this.usedHint = false,
    this.hintedCorrectColor,
    this.onHintedCorrectColor,
  });

  final String answer;
  final String value;
  final ValueChanged<String> onChanged;
  final VoidCallback onHint;
  final String hintLabel;
  final bool usedHint;
  final Color? hintedCorrectColor;
  final Color? onHintedCorrectColor;

  @override
  State<KanjiAnswerEntry> createState() => _KanjiAnswerEntryState();
}

class _KanjiAnswerEntryState extends State<KanjiAnswerEntry> {
  late final TextEditingController _controller;

  bool get _isCorrect => widget.value == widget.answer;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
  }

  @override
  void didUpdateWidget(KanjiAnswerEntry oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _controller.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final correctPrefix =
        widget.value.isNotEmpty && widget.answer.startsWith(widget.value);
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
        color: _isCorrect ? correctBackground : colorScheme.surface,
        border: Border.all(
          color:
              _isCorrect || correctPrefix ? correctColor : colorScheme.primary,
          width: 2,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: _isCorrect
                ? KanjiCheckBadge(
                    size: 32,
                    reduceMotion: MediaQuery.of(context).disableAnimations,
                    badgeColor: correctColor,
                    checkColor: badgeCheckColor,
                  )
                : Tooltip(
                    message: widget.hintLabel,
                    child: IconButton(
                      onPressed: widget.onHint,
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
          ),
          Expanded(
            child: TextField(
              controller: _controller,
              onChanged: widget.onChanged,
              autocorrect: false,
              enableSuggestions: false,
              readOnly: _isCorrect,
              maxLength: expectedKanaCount,
              cursorColor: widget.usedHint && correctPrefix
                  ? correctColor
                  : colorScheme.primary,
              style: theme.textTheme.titleMedium?.copyWith(
                color: _isCorrect || correctPrefix
                    ? correctColor
                    : colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
              decoration: const InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 6),
                counterText: '',
                isDense: true,
              ),
            ),
          ),
          Padding(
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
                        color: _isCorrect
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
          ),
        ],
      ),
    );
  }
}
