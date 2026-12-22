import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

/// Nalelu's exercise answer input: the shared input with Nalelu's theme
/// colors, wired to [attempt] so every exercise records hints
/// and wrong answers the same way.
class NaUniversalTextInputWrapper extends StatelessWidget {
  const NaUniversalTextInputWrapper({
    super.key,
    required this.attempt,
    this.inputKey,
    required this.fieldKey,
    required this.value,
    required this.correctValues,
    required this.onChanged,
    this.onFocused,
    this.onHintUsed,
    this.onCorrect,
    this.showHintString = false,
    this.showMaxLength = false,
    this.showProgressDots = true,
    this.autofocus = false,
    this.scrollPadding = const EdgeInsets.all(20),
    this.beckon = false,
    this.showTip = true,
  });

  /// [scrollPadding] for an input with the exercise's button row right under
  /// it: focusing it brings the buttons above the keyboard too.
  static const revealActionsBelow = EdgeInsets.fromLTRB(20, 20, 20, 96);

  final NAnswerAttempt attempt;

  /// Gives the exercise's Hint button access to the input's `giveHint`.
  final GlobalKey<NUniversalTextInputState>? inputKey;

  /// Identifies this field within [attempt].
  final String fieldKey;
  final String value;
  final List<String> correctValues;
  final ValueChanged<String> onChanged;

  final VoidCallback? onFocused;

  /// Called after the hint is recorded on [attempt], to rebuild or save.
  final VoidCallback? onHintUsed;
  final VoidCallback? onCorrect;
  final bool showHintString;
  final bool showMaxLength;
  final bool showProgressDots;
  final bool autofocus;
  final EdgeInsets scrollPadding;

  /// Marks the field to answer next: it glows and says "Tap to type" until
  /// the learner focuses it.
  final bool beckon;

  /// Lets this field show the tip on where to type while it is the field to
  /// answer, on a session's first question. Off where the tip doesn't fit.
  final bool showTip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final naleluColors = theme.extension<NaleluThemeColors>();
    final hintedCorrectColor =
        naleluColors?.hintedCorrect ?? colorScheme.secondary;
    return NUniversalTextInput(
      key: inputKey,
      value: value,
      correctValues: correctValues,
      onChanged: onChanged,
      onHintUsed: () {
        attempt.useHint(fieldKey);
        onHintUsed?.call();
      },
      onCorrect: onCorrect,
      onFocused: onFocused,
      onFocusLost: (text) => attempt.leaveField(
        (key: fieldKey, value: text, correctValues: correctValues),
      ),
      showHintString: showHintString,
      showMaxLength: showMaxLength,
      showProgressDots: showProgressDots,
      usedHint: attempt.isHinted(fieldKey),
      readOnly: attempt.completionHandled,
      autofocus: autofocus,
      scrollPadding: scrollPadding,
      beckon: beckon,
      beckonPlaceholder: NA.t('tap_to_type'),
      tip: showTip ? NA.t('answer_tip') : null,
      correctColor: colorScheme.tertiary,
      hintedCorrectColor: hintedCorrectColor,
      onCorrectColor: colorScheme.onTertiary,
    );
  }
}
