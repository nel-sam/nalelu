import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';

/// Opens [chart] on top of the current screen. It takes the room between Hint
/// and Next in the button row of an exercise.
///
/// It always reads "Guide"; [tooltip] names the chart it opens. The icon goes
/// first when space is short, then the word shrinks.
class NaChartButton extends StatelessWidget {
  const NaChartButton({
    super.key,
    required this.tooltip,
    required this.chart,
  });

  final String tooltip;

  /// Builds the chart page when the button is pressed, so it can read the
  /// exercise's current state at that moment.
  final WidgetBuilder chart;

  static const _height = 52.0;
  static const _padding = 10.0;
  static const _iconSize = 20.0;
  static const _iconGap = 6.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textStyle = (theme.textTheme.labelLarge ?? const TextStyle())
        .copyWith(fontSize: 15, height: 1.15, fontWeight: FontWeight.w800);
    return Tooltip(
      message: tooltip,
      child: SizedBox(
        height: _height,
        child: FilledButton(
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: chart),
          ),
          style: FilledButton.styleFrom(
            backgroundColor: colorScheme.secondaryContainer,
            foregroundColor: colorScheme.onSecondaryContainer,
            padding: const EdgeInsets.symmetric(horizontal: _padding),
            textStyle: textStyle,
          ),
          child: LayoutBuilder(
            builder: (context, constraints) =>
                _buildLabel(context, constraints.maxWidth, textStyle),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context, double width, TextStyle style) {
    final text = Text(NA.t('guide'), maxLines: 1);
    if (_textWidth(context, style) + _iconGap + _iconSize > width) {
      return FittedBox(fit: BoxFit.scaleDown, child: text);
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.list, size: _iconSize),
        const SizedBox(width: _iconGap),
        text,
      ],
    );
  }

  double _textWidth(BuildContext context, TextStyle style) {
    final painter = TextPainter(
      text: TextSpan(text: NA.t('guide'), style: style),
      textDirection: Directionality.of(context),
      textScaler: MediaQuery.textScalerOf(context),
      maxLines: 1,
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width;
  }
}
