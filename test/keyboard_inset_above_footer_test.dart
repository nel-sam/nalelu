import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/keyboard_inset_above_footer.dart';

void main() {
  Future<double> insetSeenBelowFooter(
    WidgetTester tester, {
    required double keyboard,
    required double footer,
  }) async {
    tester.view.physicalSize = const Size(400, 800);
    tester.view.devicePixelRatio = 1;
    tester.view.viewInsets = FakeViewPadding(bottom: keyboard);
    addTearDown(tester.view.reset);

    late double seen;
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
                    seen = MediaQuery.viewInsetsOf(context).bottom;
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
    expect(await insetSeenBelowFooter(tester, keyboard: 300, footer: 90), 210);
  });

  testWidgets('a keyboard shorter than the footer covers nothing',
      (tester) async {
    expect(await insetSeenBelowFooter(tester, keyboard: 60, footer: 90), 0);
  });

  testWidgets('with no footer the whole keyboard counts', (tester) async {
    expect(await insetSeenBelowFooter(tester, keyboard: 300, footer: 0), 300);
  });
}
