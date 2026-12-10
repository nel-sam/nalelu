import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/coach_tip_numbers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_coach_tip_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';

/// Shows [NCoachTipSheet] with Nalelu's coach, labels and a link to the
/// Number chart. Exercises only supply what the tip says, and which
/// [numbers] to show as examples, if any.
Future<void> showNaCoachTipSheet({
  required BuildContext context,
  required String title,
  required String description,
  CoachTipNumbers? numbers,
}) {
  return showCoachTipSheet(
    context: context,
    coachLabel: NA.t('coach_tip'),
    avatar: '師',
    title: title,
    description: description,
    examplesTitle: numbers?.title ?? '',
    examples: numbers?.examples ?? const [],
    linkText: NA.t('seeNumberChart'),
    linkDestination: (_) => const NumberChart(),
    dismissText: NA.t('gotIt'),
  );
}
