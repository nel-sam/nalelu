import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

/// Nalelu's exercise answer input: the shared input with Nalelu's theme
/// colors and hint text, wired to [attempt] so every exercise records hints
/// and wrong answers the same way.
class NaUniversalTextInputWrapper extends StatelessWidget {
  const NaUniversalTextInputWrapper({
    super.key,
    required this.attempt,
    required this.fieldKey,
    required this.value,
    required this.correctValues,
    required this.onChanged,
    this.onHintUsed,
    this.onCorrect,
    this.showHintString = false,
    this.showMaxLength = false,
    this.showProgressDots = true,
    this.autofocus = false,
  });

  final AnswerAttempt attempt;

  /// Identifies this field within [attempt].
  final String fieldKey;
  final String value;
  final List<String> correctValues;
  final ValueChanged<String> onChanged;

  /// Called after the hint is recorded on [attempt], to rebuild or save.
  final VoidCallback? onHintUsed;
  final VoidCallback? onCorrect;
  final bool showHintString;
  final bool showMaxLength;
  final bool showProgressDots;
  final bool autofocus;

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
      hintTooltip: NA.t('hint'),
      onHintUsed: () {
        attempt.useHint(fieldKey);
        onHintUsed?.call();
      },
      onCorrect: onCorrect,
      onFocusLost: (text) => attempt.leaveField(
        (key: fieldKey, value: text, correctValues: correctValues),
      ),
      showHintString: showHintString,
      showMaxLength: showMaxLength,
      showProgressDots: showProgressDots,
      usedHint: attempt.isHinted(fieldKey),
      readOnly: attempt.completionHandled,
      autofocus: autofocus,
      correctColor: colorScheme.tertiary,
      hintedCorrectColor: hintedCorrectColor,
      onCorrectColor: colorScheme.onTertiary,
    );
  }
}
