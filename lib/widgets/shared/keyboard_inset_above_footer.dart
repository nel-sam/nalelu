import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// For a [child] that sits at the top of the screen with something below it,
/// like the ad banner: the keyboard covers that part first, so [child] only
/// gets the part of the keyboard that actually overlaps it as its bottom view
/// inset. Without this, screens resizing for the keyboard leave a gap the
/// height of the banner above it.
///
/// The same goes for the home indicator: only what is left of it above the
/// footer counts as [child]'s bottom padding.
class KeyboardInsetAboveFooter extends StatelessWidget {
  const KeyboardInsetAboveFooter({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final media = MediaQuery.of(context);
        final footerHeight = media.size.height - constraints.maxHeight;
        double covered(double inset) => math.max(0.0, inset - footerHeight);
        return MediaQuery(
          data: media.copyWith(
            viewInsets: media.viewInsets
                .copyWith(bottom: covered(media.viewInsets.bottom)),
            padding:
                media.padding.copyWith(bottom: covered(media.padding.bottom)),
            viewPadding: media.viewPadding
                .copyWith(bottom: covered(media.viewPadding.bottom)),
          ),
          child: child,
        );
      },
    );
  }
}
