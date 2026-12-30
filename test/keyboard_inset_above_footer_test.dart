import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/keyboard_inset_above_footer.dart';

void main() {
  Future<MediaQueryData> mediaAboveFooter(
    WidgetTester tester, {
    double keyboard = 0,
    double homeIndicator = 0,
    required double footer,
  }) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
    tester.view.padding = FakeViewPadding(bottom: homeIndicator);
    tester.view.viewPadding = FakeViewPadding(bottom: homeIndicator);
    addTearDown(tester.view.reset);

    late MediaQueryData seen;
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: MediaQuery(
          data: MediaQueryData.fromView(tester.view),
          child: Column(
            children: [
              Expanded(
                child: KeyboardInsetAboveFooter(
                  child: Builder(builder: (context) {
                    seen = MediaQuery.of(context);
                    return const SizedBox.expand();
                  }),
                ),
              ),
              SizedBox(height: footer),
            ],
          ),
        ),
      ),
    );
    return seen;
  }

  testWidgets('the keyboard covers the footer first', (tester) async {
    final media = await mediaAboveFooter(tester, keyboard: 300, footer: 90);
    expect(media.viewInsets.bottom, 210);
  });

  testWidgets('a keyboard shorter than the footer covers nothing',
      (tester) async {
    final media = await mediaAboveFooter(tester, keyboard: 60, footer: 90);
    expect(media.viewInsets.bottom, 0);
  });

  testWidgets('with no footer the whole keyboard counts', (tester) async {
    final media = await mediaAboveFooter(tester, keyboard: 300, footer: 0);
    expect(media.viewInsets.bottom, 300);
  });

  testWidgets('the footer covers the home indicator', (tester) async {
    final media = await mediaAboveFooter(tester, homeIndicator: 34, footer: 84);
    expect(media.padding.bottom, 0);
    expect(media.viewPadding.bottom, 0);
  });

  testWidgets('with no footer the home indicator keeps its room',
      (tester) async {
    final media = await mediaAboveFooter(tester, homeIndicator: 34, footer: 0);
    expect(media.padding.bottom, 34);
    expect(media.viewPadding.bottom, 34);
  });
}
