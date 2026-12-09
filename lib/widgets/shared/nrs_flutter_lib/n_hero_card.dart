import 'package:material_ui/material_ui.dart';

/// A full-width card sitting on a colored ledge: a [ledgeColor] slab behind
/// the card shows [ledgeHeight] below it, like a hard drop shadow.
///
/// The ledge is a separate box behind the card rather than a bottom border,
/// so it keeps its full width under the rounded corners.
class NHeroCard extends StatelessWidget {
  const NHeroCard({
    super.key,
    required this.color,
    required this.ledgeColor,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.ledgeHeight = 8,
    this.radius = 28,
  });

  final Color color;
  final Color ledgeColor;
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double ledgeHeight;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(bottom: ledgeHeight),
      decoration: BoxDecoration(color: ledgeColor, borderRadius: borderRadius),
      // Material so buttons inside the card get ink splashes, clipped to it.
      child: Material(
        color: color,
        borderRadius: borderRadius,
        clipBehavior: Clip.antiAlias,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}
