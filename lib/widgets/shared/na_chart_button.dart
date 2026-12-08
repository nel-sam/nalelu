import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_chart_button.dart';

/// [NChartButton] with Nalelu's theme colors, opening [chart] on top of the
/// current screen.
class NaChartButton extends StatelessWidget {
  const NaChartButton({
    super.key,
    required this.text,
    required this.chart,
  });

  final String text;

  /// Builds the chart page when the button is pressed, so it can read the
  /// exercise's current state at that moment.
  final WidgetBuilder chart;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NChartButton(
      text: text,
      onPressed: () => Navigator.of(context).push(
        MaterialPageRoute<void>(builder: chart),
      ),
      backgroundColor: colorScheme.secondaryContainer,
      foregroundColor: colorScheme.onSecondaryContainer,
      ringColor: colorScheme.surfaceContainerLow,
      shadowColor: colorScheme.shadow,
    );
  }
}
