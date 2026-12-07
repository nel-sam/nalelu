import 'package:material_ui/material_ui.dart';

// Keep UniversalTextInput language-agnostic; it is intended to move to
// `nrs_flutter_lib` once its API is stable.
enum UniversalTextInputStatus {
  empty,
  correctPrefix,
  incorrect,
  correct,
}

/// Builds a replacement leading accessory, with a callback to apply one hint.
typedef UniversalInputAccessoryBuilder = Widget Function(
  BuildContext context,
  UniversalTextInputStatus status,
  VoidCallback applyHint,
);

UniversalTextInputStatus universalTextInputStatus({
  required String value,
  required List<String> correctValues,
}) {
  if (value.isEmpty) return UniversalTextInputStatus.empty;

  final normalizedValue = value.toLowerCase();
  final answers = correctValues.where((answer) => answer.isNotEmpty);
  if (answers.any((answer) => answer.toLowerCase() == normalizedValue)) {
    return UniversalTextInputStatus.correct;
  }
  if (answers
      .any((answer) => answer.toLowerCase().startsWith(normalizedValue))) {
    print('Correct: ' + normalizedValue); // TODO: remove
    return UniversalTextInputStatus.correctPrefix;
  }

  print('Wrong: ' + normalizedValue); // TODO: remove
  return UniversalTextInputStatus.incorrect;
}

String? nextUniversalHintValue({
  required String value,
  required List<String> correctValues,
}) {
  final answers = correctValues.where((answer) => answer.isNotEmpty).toList();
  if (answers.isEmpty) return null;

  final normalizedValue = value.toLowerCase();
  final answer = answers.firstWhere(
    (candidate) => candidate.toLowerCase().startsWith(normalizedValue),
    orElse: () => answers.first,
  );
  final answerRunes = answer.runes.toList();
  final valueLength = value.runes.length;
  if (valueLength >= answerRunes.length &&
      answer.toLowerCase() == normalizedValue) {
    return null;
  }

  final isPrefix = valueLength < answerRunes.length &&
      answer.toLowerCase().startsWith(normalizedValue);
  final nextLength = isPrefix ? valueLength + 1 : 1;
  return String.fromCharCodes(answerRunes.take(nextLength));
}

/// Free-form answer input for language-learning exercises.
class UniversalTextInput extends StatefulWidget {
  const UniversalTextInput({
    super.key,
    required this.value,
    required this.correctValues,
    required this.onChanged,
    this.onHintUsed,
    this.onCorrect,
    this.hintLabel,
    this.showHintString = true,
    this.leadingBuilder,
    this.trailingBuilder,
    this.showMaxLength = true,
    this.readOnly = false,
    this.autofocus = false,
    this.showIncorrect = true,
    this.style,
    this.decoration,
    this.correctColor,
    this.correctPrefixColor,
    this.colorCursorOnCorrectPrefix = true,
    this.neutralizeIncorrect = false,
  });

  /// Current answer value. The parent owns the value and updates it via
  /// [onChanged].
  final String value;

  /// Accepted answers. Matching is case-insensitive.
  final List<String> correctValues;
  final ValueChanged<String> onChanged;

  /// Called when a hint is applied, before the updated value is reported.
  final VoidCallback? onHintUsed;

  /// Called when the answer changes from not-correct to correct.
  final VoidCallback? onCorrect;

  /// Tooltip label for the default hint button.
  final String? hintLabel;

  /// Shows dash placeholders sized to the longest accepted answer.
  final bool showHintString;

  /// Replaces the default hint button.
  final UniversalInputAccessoryBuilder? leadingBuilder;

  /// Replaces the default trailing status icon.
  final Widget Function(
    BuildContext context,
    UniversalTextInputStatus status,
  )? trailingBuilder;

  /// Shows the character counter. Input length is still limited to the longest
  /// accepted answer when this is false.
  final bool showMaxLength;

  /// Prevents editing and hint application.
  final bool readOnly;

  /// Requests focus when this field is created.
  final bool autofocus;

  /// Shows non-matching input as incorrect instead of a provisional prefix.
  final bool showIncorrect;

  final TextStyle? style;
  final InputDecoration? decoration;

  /// Color used for complete correct answers.
  final Color? correctColor;

  /// Optional color used for matching prefixes without a complete answer.
  final Color? correctPrefixColor;

  /// Uses [correctColor] for the cursor while the answer is a correct prefix.
  final bool colorCursorOnCorrectPrefix;

  /// Treats nonmatching input as an editable prefix instead of an error.
  final bool neutralizeIncorrect;

  @override
  State<UniversalTextInput> createState() => _UniversalTextInputState();
}

class _UniversalTextInputState extends State<UniversalTextInput> {
  late final TextEditingController _controller;
  late final FocusNode _focusNode;

  UniversalTextInputStatus _statusFor(String value) {
    final status = universalTextInputStatus(
      value: value,
      correctValues: widget.correctValues,
    );
    if (!widget.showIncorrect && status == UniversalTextInputStatus.incorrect) {
      return UniversalTextInputStatus.correctPrefix;
    }
    return status;
  }

  UniversalTextInputStatus get _status => _statusFor(widget.value);

  int? get _effectiveMaxLength {
    final length = widget.correctValues.fold<int>(
      0,
      (longest, answer) =>
          answer.runes.length > longest ? answer.runes.length : longest,
    );
    return length == 0 ? null : length;
  }

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: widget.value);
    _focusNode = FocusNode();
  }

  @override
  void didUpdateWidget(UniversalTextInput oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != _controller.text) {
      _setControllerValue(widget.value);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  void _setControllerValue(String value) {
    _controller.value = TextEditingValue(
      text: value,
      selection: TextSelection.collapsed(offset: value.length),
    );
  }

  void _handleChanged(String value) {
    final previousStatus = _displayStatus(widget.value);
    final nextStatus = _displayStatus(value);

    widget.onChanged(value);
    if (nextStatus == UniversalTextInputStatus.correct &&
        previousStatus != UniversalTextInputStatus.correct) {
      widget.onCorrect?.call();
    }
  }

  void _applyHint() {
    if (widget.readOnly || _status == UniversalTextInputStatus.correct) return;

    final nextValue = nextUniversalHintValue(
      value: widget.value,
      correctValues: widget.correctValues,
    );
    if (nextValue == null) return;

    widget.onHintUsed?.call();
    _setControllerValue(nextValue);
    _handleChanged(nextValue);
    _focusNode.requestFocus();
  }

  String? _hintText() {
    if (!widget.showHintString) return null;

    final maxLength = _effectiveMaxLength;
    if (maxLength == null || maxLength == 0) return null;
    return List.filled(maxLength, '-').join();
  }

  Widget? _buildLeading(BuildContext context) {
    if (widget.leadingBuilder != null) {
      return widget.leadingBuilder!(context, _status, _applyHint);
    }
    if (_status == UniversalTextInputStatus.correct) return null;

    final answerAvailable =
        widget.correctValues.any((answer) => answer.isNotEmpty);
    final onPressed = widget.readOnly || !answerAvailable ? null : _applyHint;
    final button = IconButton(
      onPressed: onPressed,
      icon: const Icon(Icons.info_outline),
    );

    if (widget.hintLabel == null || widget.hintLabel!.isEmpty) return button;
    return Tooltip(message: widget.hintLabel!, child: button);
  }

  Widget? _buildTrailing(BuildContext context) {
    if (widget.trailingBuilder != null) {
      return widget.trailingBuilder!(context, _status);
    }
    final colorScheme = Theme.of(context).colorScheme;
    final (icon, color) = switch (_status) {
      UniversalTextInputStatus.empty => (
          Icons.circle_outlined,
          colorScheme.outline,
        ),
      UniversalTextInputStatus.correctPrefix => (
          Icons.circle_outlined,
          colorScheme.primary,
        ),
      UniversalTextInputStatus.incorrect => (
          Icons.cancel_outlined,
          colorScheme.error,
        ),
      UniversalTextInputStatus.correct => (
          Icons.check_circle,
          widget.correctColor ?? colorScheme.tertiary,
        ),
    };

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Icon(icon, color: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final status = _status;
    final correctColor = widget.correctColor ?? colorScheme.tertiary;
    final correctPrefixColor = widget.correctPrefixColor ?? correctColor;
    final isCorrect = status == UniversalTextInputStatus.correct;
    final isCorrectPrefix = status == UniversalTextInputStatus.correctPrefix;
    final isCorrectOrPrefix = isCorrect || isCorrectPrefix;
    final borderColor = switch (status) {
      UniversalTextInputStatus.empty => colorScheme.outlineVariant,
      UniversalTextInputStatus.correctPrefix ||
      UniversalTextInputStatus.correct =>
        correctColor,
      UniversalTextInputStatus.incorrect => colorScheme.error,
    };
    final defaultBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: borderColor),
    );
    final defaultFocusedBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: BorderSide(color: borderColor, width: 2),
    );
    final decoration = (widget.decoration ??
            InputDecoration(
              border: defaultBorder,
              enabledBorder: defaultBorder,
              focusedBorder: defaultFocusedBorder,
              isDense: true,
            ))
        .copyWith(
      hintText: widget.decoration?.hintText ?? _hintText(),
      counterText: widget.showMaxLength ? widget.decoration?.counterText : '',
    );
    final leading = _buildLeading(context);
    final trailing = _buildTrailing(context);

    return Row(
      children: [
        if (leading != null) leading,
        Expanded(
          child: TextField(
            controller: _controller,
            focusNode: _focusNode,
            autofocus: widget.autofocus,
            onChanged: _handleChanged,
            autocorrect: false,
            enableSuggestions: false,
            keyboardType: TextInputType.text,
            readOnly:
                widget.readOnly || status == UniversalTextInputStatus.correct,
            maxLength: _effectiveMaxLength,
            cursorColor: widget.colorCursorOnCorrectPrefix && isCorrectOrPrefix
                ? isCorrectPrefix
                    ? correctPrefixColor
                    : correctColor
                : colorScheme.primary,
            style: (widget.style ?? theme.textTheme.bodyMedium)?.copyWith(
              color: isCorrect
                  ? correctColor
                  : isCorrectPrefix
                      ? correctPrefixColor
                      : colorScheme.onSurface,
            ),
            decoration: decoration,
          ),
        ),
        if (trailing != null) trailing,
      ],
    );
  }
}
