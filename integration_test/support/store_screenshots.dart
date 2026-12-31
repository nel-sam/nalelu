import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

/// Where the images go, a folder on the Mac: a simulator can write there.
/// Set by store_screenshots.sh.
const _directory = String.fromEnvironment('SCREENSHOT_DIR');

/// The screens the stores ask for, by folder: pixels, pixel ratio and the
/// height of the status bar, which stays empty.
///
/// Google Play refuses images more than twice as tall as wide, so it can't
/// take the iPhone ones.
const storeScreens = {
  'app-store-iphone-6.9': (size: Size(1320, 2868), ratio: 3.0, top: 62.0),
  'app-store-ipad-13': (size: Size(2064, 2752), ratio: 2.0, top: 24.0),
  'google-play-phone': (size: Size(1236, 2472), ratio: 3.0, top: 24.0),
  'google-play-tablet': (size: Size(1600, 2560), ratio: 2.0, top: 24.0),
};

/// Takes store screenshots of what [show] made of the main menu, on every
/// store's screen, as `<store and device>/<name>.png`.
void storeScreenshot(
  String name, {
  required Widget Function() app,
  required Future<void> Function(WidgetTester tester) show,
}) {
  for (final MapEntry(key: folder, value: screen) in storeScreens.entries) {
    testWidgets('$name on $folder', (tester) async {
      final view = tester.view
        ..physicalSize = screen.size
        ..devicePixelRatio = screen.ratio
        ..padding = FakeViewPadding(top: screen.top * screen.ratio)
        ..viewPadding = FakeViewPadding(top: screen.top * screen.ratio)
        ..viewInsets = FakeViewPadding.zero;
      addTearDown(view.reset);

      final key = GlobalKey();
      await tester.pumpWidget(RepaintBoundary(key: key, child: app()));
      await settle(tester, maxWait: const Duration(seconds: 2));
      await show(tester);
      await settle(tester, maxWait: const Duration(seconds: 3));

      expect(tester.takeException(), isNull);
      if (_directory.isEmpty) return;
      final boundary =
          key.currentContext?.findRenderObject() as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: screen.ratio);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      image.dispose();
      if (png == null) fail('Could not encode $name.');
      final file = File('$_directory/$folder/$name.png');
      await file.parent.create(recursive: true);
      await file.writeAsBytes(png.buffer.asUint8List());
    });
  }
}

/// Answers every question of an open Coach, all but the first right, up to
/// the feedback.
Future<void> finishCoach(
  WidgetTester tester, {
  required int right,
  required String next,
}) async {
  var isFirst = true;
  while (find.byType(ListTile).evaluate().isNotEmpty) {
    await tapAndSettle(
      tester,
      find.byType(ListTile).at(isFirst ? (right + 1) % 3 : right),
    );
    isFirst = false;
    await tapAndSettle(tester, find.text(next));
  }
}

/// Opens [page] on top of the main menu.
Future<void> openPage(WidgetTester tester, Widget page) async {
  tester
      .state<NavigatorState>(find.byType(Navigator).first)
      .push(MaterialPageRoute<void>(builder: (_) => page));
  await settle(tester, maxWait: const Duration(seconds: 2));
}
