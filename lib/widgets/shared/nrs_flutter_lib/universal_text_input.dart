import 'package:material_ui/material_ui.dart';
// TODO: switch to shared library once everything is moved
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';

enum UniversalTextInputStatus {
  empty,
  correctPrefix,
  incorrect,
  correct,
}

typedef UniversalTextInputAccessoryBuilder = Widget Function(
  BuildContext context,
  UniversalTextInputStatus status,
  VoidCallback applyHint,
  bool usedHint,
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
    return UniversalTextInputStatus.correctPrefix;
  }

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

/// Free-form answer input and its exercise feedback visuals.
class UniversalTextInput extends StatefulWidget {
  const UniversalTextInput({
    super.key,
    required this.value,
    required this.correctValues,
    required this.onChanged,
    required this.hintTooltip,
    this.onHintUsed,
    this.onCorrect,
    this.enableInteractiveSelection = true,
    this.showHintString = true,
    this.showMaxLength = true,
    this.showProgressDots = true,
    this.usedHint = false,
    this.readOnly = false,
    this.autofocus = false,
    this.showIncorrect = true,
    this.neutralizeIncorrect = false,
    this.correctColor,
    this.hintedCorrectColor,
    this.onCorrectColor,
    this.leadingAccessoryBuilder,
    this.trailingAccessoryBuilder,
  });

  /// Current answer value. The parent owns the value and updates it via
  /// [onChanged].
  final String value;

  /// Accepted answers. Matching is case-insensitive.
  final List<String> correctValues;
  final ValueChanged<String> onChanged;

  /// Hint button tooltip, shown on long-press and read by screen readers.
  final String hintTooltip;

  /// Called when a hint is applied, before the updated value is reported.
  final VoidCallback? onHintUsed;

  /// Called when the answer changes from not-correct to correct.
  final VoidCallback? onCorrect;

  /// Enables text selection handles and the selection toolbar.
  final bool enableInteractiveSelection;

  /// Shows dash placeholders sized to the longest accepted answer.
  final bool showHintString;

  /// Shows Flutter's character counter.
  final bool showMaxLength;

  /// Shows one progress dot per character in the longest accepted answer.
  final bool showProgressDots;

  /// Applies the hinted-answer theme colors to input feedback.
  final bool usedHint;

  /// Prevents editing and hint application.
  final bool readOnly;

  /// Requests focus when this field is created.
  final bool autofocus;

  /// Shows non-matching input as incorrect instead of a provisional prefix.
  final bool showIncorrect;

  /// Treats nonmatching input as an editable prefix instead of an error.
  final bool neutralizeIncorrect;

  /// Optional color override for correct answers.
  final Color? correctColor;

  /// Optional color override for hinted answers.
  final Color? hintedCorrectColor;

  /// Optional check-mark color for the completion badge.
  final Color? onCorrectColor;

  /// Optional exercise-specific content inside the input's leading/trailing
  /// accessory slots.
  final UniversalTextInputAccessoryBuilder? leadingAccessoryBuilder;
  final UniversalTextInputAccessoryBuilder? trailingAccessoryBuilder;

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
    if (status == UniversalTextInputStatus.incorrect &&
        (widget.neutralizeIncorrect || !widget.showIncorrect)) {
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
    final previousStatus = _statusFor(widget.value);
    final nextStatus = _statusFor(value);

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

  Widget _buildLeading(
    BuildContext context,
    ColorScheme colorScheme,
    Color correctColor,
  ) {
    final leadingAccessoryBuilder = widget.leadingAccessoryBuilder;
    if (leadingAccessoryBuilder != null) {
      final accessory = leadingAccessoryBuilder(
        context,
        _status,
        _applyHint,
        widget.usedHint,
      );
      if (_status == UniversalTextInputStatus.correct && !widget.usedHint) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            accessory,
            Padding(
              padding: const EdgeInsets.only(left: 6),
              child: RewardCheckBadge(
                size: 32,
                reduceMotion: MediaQuery.of(context).disableAnimations,
                badgeColor: correctColor,
                checkColor: widget.onCorrectColor ?? colorScheme.onTertiary,
              ),
            ),
          ],
        );
      }
      return accessory;
    }

    if (_status == UniversalTextInputStatus.correct && !widget.usedHint) {
      return Padding(
        padding: const EdgeInsets.only(left: 8),
        child: RewardCheckBadge(
          size: 32,
          reduceMotion: MediaQuery.of(context).disableAnimations,
          badgeColor: correctColor,
          checkColor: widget.onCorrectColor ?? colorScheme.onTertiary,
        ),
      );
    }

    final answerAvailable =
        widget.correctValues.any((answer) => answer.isNotEmpty);
    final button = IconButton(
      onPressed: widget.readOnly ||
              !answerAvailable ||
              _status == UniversalTextInputStatus.correct
          ? null
          : _applyHint,
      icon: Container(
        key: const ValueKey('universal-text-input-hint-button-circle'),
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
      tooltip: widget.hintTooltip,
      constraints: const BoxConstraints.tightFor(width: 40, height: 40),
      padding: EdgeInsets.zero,
    );
    return Padding(
      padding: const EdgeInsets.only(left: 8),
      child: button,
    );
  }

  Widget _buildProgressDots(ColorScheme colorScheme, Color correctColor) {
    final expectedCount = _effectiveMaxLength ?? 0;
    final enteredCount = widget.value.runes.length;
    final enteredDotColor =
        widget.usedHint && _status == UniversalTextInputStatus.correctPrefix
            ? correctColor
            : colorScheme.primary;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: ExcludeSemantics(
        child: Wrap(
          alignment: WrapAlignment.end,
          spacing: 4,
          children: [
            for (var index = 0; index < expectedCount; index++)
              Container(
                key: ValueKey('universal-text-input-dot-$index'),
                width: 7,
                height: 7,
                decoration: BoxDecoration(
                  color: _status == UniversalTextInputStatus.correct
                      ? correctColor
                      : index < enteredCount
                          ? enteredDotColor
                          : colorScheme.outlineVariant,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final status = _status;
    final correctColor = widget.correctColor ?? colorScheme.tertiary;
    final hintedCorrectColor =
        widget.hintedCorrectColor ?? colorScheme.secondary;
    final activeCorrectColor =
        widget.usedHint ? hintedCorrectColor : correctColor;
    final isCorrect = status == UniversalTextInputStatus.correct;
    final isCorrectPrefix = status == UniversalTextInputStatus.correctPrefix;
    final isCorrectOrPrefix = isCorrect || isCorrectPrefix;
    final borderColor =
        isCorrectOrPrefix ? activeCorrectColor : colorScheme.primary;
    final entryColor = isCorrect
        ? widget.usedHint
            ? colorScheme.secondaryContainer
            : colorScheme.tertiaryContainer
        : colorScheme.surface;

    return TickerMode(
      enabled: !MediaQuery.of(context).disableAnimations,
      child: Container(
        constraints: const BoxConstraints(minHeight: 56),
        decoration: BoxDecoration(
          color: entryColor,
          border: Border.all(color: borderColor, width: 2),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            _buildLeading(context, colorScheme, activeCorrectColor),
            Expanded(
              child: TextField(
                controller: _controller,
                focusNode: _focusNode,
                autofocus: widget.autofocus,
                onChanged: _handleChanged,
                autocorrect: false,
                enableSuggestions: false,
                enableInteractiveSelection: widget.enableInteractiveSelection,
                keyboardType: TextInputType.text,
                readOnly: widget.readOnly || isCorrect,
                maxLength: _effectiveMaxLength,
                cursorColor: widget.usedHint && isCorrectPrefix
                    ? activeCorrectColor
                    : colorScheme.primary,
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: isCorrectOrPrefix
                      ? activeCorrectColor
                      : colorScheme.onSurface,
                ),
                decoration: InputDecoration(
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 6),
                  isDense: true,
                  hintText: _hintText(),
                  counterText: widget.showMaxLength ? null : '',
                ),
              ),
            ),
            if (widget.showProgressDots)
              _buildProgressDots(colorScheme, activeCorrectColor),
            if (widget.trailingAccessoryBuilder case final accessoryBuilder?)
              Padding(
                padding: const EdgeInsets.only(right: 6),
                child: accessoryBuilder(
                  context,
                  status,
                  _applyHint,
                  widget.usedHint,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
