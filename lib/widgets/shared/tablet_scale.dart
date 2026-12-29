import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Magnifies [child] on tablets, so the phone layout fills the screen instead
/// of leaving most of it empty. Phones keep their size.
///
/// The ad banner has to stay outside: ads must keep their real size.
class TabletScale extends StatelessWidget {
  const TabletScale({super.key, required this.child});

  /// The width tablets are laid out at in portrait, in logical pixels.
  static const layoutWidth = 688.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    // The shortest side, so turning the tablet keeps the text size.
    final scale = math.max(1.0, media.size.shortestSide / layoutWidth);

    return LayoutBuilder(
      builder: (context, constraints) => FittedBox(
        fit: BoxFit.fill,
        child: SizedBox.fromSize(
          size: constraints.biggest / scale,
          child: MediaQuery(
            data: media.copyWith(
              size: media.size / scale,
              devicePixelRatio: media.devicePixelRatio * scale,
              padding: media.padding / scale,
              viewPadding: media.viewPadding / scale,
              viewInsets: media.viewInsets / scale,
              systemGestureInsets: media.systemGestureInsets / scale,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
