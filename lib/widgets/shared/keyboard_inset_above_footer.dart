import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

/// For a [child] that sits at the top of the screen with something below it,
/// like the ad banner: the keyboard covers that part first, so [child] only
/// gets the part of the keyboard that actually overlaps it as its bottom view
/// inset. Without this, screens resizing for the keyboard leave a gap the
/// height of the banner above it.
class KeyboardInsetAboveFooter extends StatelessWidget {
  const KeyboardInsetAboveFooter({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final media = MediaQuery.of(context);
        final footerHeight = media.size.height - constraints.maxHeight;
        final covered = math.max(0.0, media.viewInsets.bottom - footerHeight);
        return MediaQuery(
          data: media.copyWith(
            viewInsets: media.viewInsets.copyWith(bottom: covered),
          ),
          child: child,
        );
      },
    );
  }
}
