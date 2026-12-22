import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';

/// Shows the shared reward sheet with Nalelu's title and correct-answer colors.
///
/// [usedHint] switches to the hinted-correct palette. [answers] stay visible
/// on the sheet, which covers the exercise's inputs.
Future<bool?> showNaExerciseRewardSheet({
  required BuildContext context,
  required String message,
  required String actionLabel,
  required bool usedHint,
  List<NRewardAnswer> answers = const [],
}) {
  final theme = Theme.of(context);
  final colorScheme = theme.colorScheme;
  final naleluColors = theme.extension<NaleluThemeColors>();

  return showExerciseRewardSheet(
    context: context,
    title: NA.t('nice'),
    message: message,
    actionLabel: actionLabel,
    answers: answers,
    backgroundColor: usedHint
        ? colorScheme.secondaryContainer
        : colorScheme.tertiaryContainer,
    foregroundColor: usedHint
        ? colorScheme.onSecondaryContainer
        : colorScheme.onTertiaryContainer,
    badgeColor: usedHint
        ? naleluColors?.hintedCorrect ?? colorScheme.secondary
        : colorScheme.tertiary,
    checkColor: usedHint
        ? naleluColors?.onHintedCorrect ?? colorScheme.onSecondary
        : colorScheme.onTertiary,
  );
}
