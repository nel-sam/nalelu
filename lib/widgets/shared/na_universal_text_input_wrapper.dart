import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/universal_text_input.dart';

class NaUniversalTextInputWrapper extends StatelessWidget {
  const NaUniversalTextInputWrapper({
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

  final String value;
  final List<String> correctValues;
  final ValueChanged<String> onChanged;
  final VoidCallback? onHintUsed;
  final VoidCallback? onCorrect;
  final String? hintLabel;
  final bool showHintString;
  final UniversalInputAccessoryBuilder? leadingBuilder;
  final Widget Function(
    BuildContext context,
    UniversalTextInputStatus status,
  )? trailingBuilder;
  final bool showMaxLength;
  final bool readOnly;
  final bool autofocus;
  final bool showIncorrect;
  final TextStyle? style;
  final InputDecoration? decoration;
  final Color? correctColor;
  final Color? correctPrefixColor;
  final bool colorCursorOnCorrectPrefix;
  final bool neutralizeIncorrect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return UniversalTextInput(
      value: value,
      correctValues: correctValues,
      onChanged: onChanged,
      onHintUsed: onHintUsed,
      onCorrect: onCorrect,
      hintLabel: hintLabel,
      showHintString: showHintString,
      leadingBuilder: leadingBuilder,
      trailingBuilder: trailingBuilder,
      showMaxLength: showMaxLength,
      readOnly: readOnly,
      autofocus: autofocus,
      showIncorrect: showIncorrect,
      style: style ?? theme.textTheme.bodyMedium,
      decoration: decoration,
      correctColor: correctColor ?? theme.colorScheme.tertiary,
      correctPrefixColor: correctPrefixColor,
      colorCursorOnCorrectPrefix: colorCursorOnCorrectPrefix,
      neutralizeIncorrect: neutralizeIncorrect,
    );
  }
}
