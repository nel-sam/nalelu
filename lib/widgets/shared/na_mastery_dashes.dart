import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/mastery_dashes.dart';

/// Applies Nalelu's mastery threshold to the shared mastery dashes.
class NaMasteryDashes extends StatelessWidget {
  const NaMasteryDashes({
    super.key,
    required this.completedCount,
    this.segmentWidth = 14,
    this.segmentHeight = 8,
    this.spacing = 3,
    this.radius = 5,
  });

  final int completedCount;
  final double segmentWidth;
  final double segmentHeight;
  final double spacing;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return MasteryDashes(
      completedCount: completedCount,
      total: masteryThreshold,
      segmentWidth: segmentWidth,
      segmentHeight: segmentHeight,
      spacing: spacing,
      radius: radius,
    );
  }
}
