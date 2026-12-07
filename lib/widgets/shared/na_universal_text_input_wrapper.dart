import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

/// Supplies Nalelu theme colors and completion feedback to the shared input.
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
    this.showMaxLength = true,
    this.showProgressDots = true,
    this.usedHint = false,
    this.readOnly = false,
    this.autofocus = false,
    this.showIncorrect = true,
    this.neutralizeIncorrect = false,
  });

  final String value;
  final List<String> correctValues;
  final ValueChanged<String> onChanged;
  final VoidCallback? onHintUsed;
  final VoidCallback? onCorrect;
  final String? hintLabel;
  final bool showHintString;
  final bool showMaxLength;
  final bool showProgressDots;
  final bool usedHint;
  final bool readOnly;
  final bool autofocus;
  final bool showIncorrect;
  final bool neutralizeIncorrect;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final naleluColors = theme.extension<NaleluThemeColors>();
    final hintedCorrectColor =
        naleluColors?.hintedCorrect ?? colorScheme.secondary;
    return UniversalTextInput(
      value: value,
      correctValues: correctValues,
      onChanged: onChanged,
      onHintUsed: onHintUsed,
      onCorrect: onCorrect,
      hintLabel: hintLabel,
      showHintString: showHintString,
      showMaxLength: showMaxLength,
      showProgressDots: showProgressDots,
      usedHint: usedHint,
      readOnly: readOnly,
      autofocus: autofocus,
      showIncorrect: showIncorrect,
      neutralizeIncorrect: neutralizeIncorrect,
      correctColor: colorScheme.tertiary,
      hintedCorrectColor: hintedCorrectColor,
      onCorrectColor: colorScheme.onTertiary,
    );
  }
}
