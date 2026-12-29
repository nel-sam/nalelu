import 'package:flutter/widgets.dart';
import 'package:nalelu/widgets/shared/tablet_scale.dart';

/// Keeps [child] in a centered column on screens wider than [maxWidth], such as
/// a tablet in landscape.
class MaxWidthContent extends StatelessWidget {
  const MaxWidthContent({
    super.key,
    required this.child,
    this.maxWidth = TabletScale.layoutWidth,
  });

  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        // The iOS page transition paints a shadow left of each page.
        child: ClipRect(
          child: SizedBox(
            width: double.infinity,
            child: child,
          ),
        ),
      ),
    );
  }
}
