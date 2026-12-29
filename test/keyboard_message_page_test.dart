import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/keyboard_message_page.dart';

void main() {
  Widget page() => MaterialApp(
        home: KeyboardMessage(
          detailsText: "You'll need a Japanese keyboard",
          instructionsButtonText: 'Instructions',
          continueLinkText: 'Continue',
          onContinue: () async {},
        ),
      );

  testWidgets('links to both setup guides on Android', (tester) async {
    await tester.pumpWidget(page());
    expect(find.text('iPhone & iPad'), findsOneWidget);
    expect(find.text('Android'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.android));

  testWidgets('does not mention Android on iOS', (tester) async {
    await tester.pumpWidget(page());
    expect(find.text('iPhone & iPad'), findsOneWidget);
    expect(find.textContaining('Android'), findsNothing);
  }, variant: TargetPlatformVariant.only(TargetPlatform.iOS));
}
