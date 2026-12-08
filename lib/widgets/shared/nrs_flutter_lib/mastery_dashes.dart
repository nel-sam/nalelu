import 'package:material_ui/material_ui.dart';

/// A row of [total] short bars, the first [completedCount] of them filled.
class MasteryDashes extends StatelessWidget {
  const MasteryDashes({
    super.key,
    required this.completedCount,
    required this.total,
    this.segmentWidth = 14,
    this.segmentHeight = 8,
    this.spacing = 3,
    this.radius = 5,
    this.filledColor,
    this.emptyColor,
  });

  final int completedCount;
  final int total;
  final double segmentWidth;
  final double segmentHeight;
  final double spacing;
  final double radius;

  /// Defaults to [ColorScheme.primary].
  final Color? filledColor;

  /// Defaults to [ColorScheme.outlineVariant].
  final Color? emptyColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < total; index++)
          Container(
            width: segmentWidth,
            height: segmentHeight,
            margin: EdgeInsets.only(right: index == total - 1 ? 0 : spacing),
            decoration: BoxDecoration(
              color: index < completedCount
                  ? filledColor ?? colorScheme.primary
                  : emptyColor ?? colorScheme.outlineVariant,
              borderRadius: BorderRadius.circular(radius),
            ),
          ),
      ],
    );
  }
}
