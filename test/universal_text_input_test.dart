import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

void main() {
  test('classifies empty, correct-prefix, incorrect, and correct answers', () {
    const answers = ['東京', 'とうきょう'];

    expect(
      universalTextInputStatus(value: '', correctValues: answers),
      UniversalTextInputStatus.empty,
    );
    expect(
      universalTextInputStatus(value: '東', correctValues: answers),
      UniversalTextInputStatus.correctPrefix,
    );
    expect(
      universalTextInputStatus(value: '東西', correctValues: answers),
      UniversalTextInputStatus.incorrect,
    );
    expect(
      universalTextInputStatus(value: 'とうきょう', correctValues: answers),
      UniversalTextInputStatus.correct,
    );
  });

  testWidgets('hints advance through the first correct value', (tester) async {
    var value = '';
    var hintUses = 0;
    var correctCallbacks = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => UniversalTextInput(
              value: value,
              correctValues: const ['東京', 'とうきょう'],
              hintTooltip: 'Hint',
              onHintUsed: () => hintUses++,
              onCorrect: () => correctCallbacks++,
              onChanged: (nextValue) => setState(() => value = nextValue),
            ),
          ),
        ),
      ),
    );

    expect(find.byKey(const ValueKey('universal-text-input-dot-0')),
        findsOneWidget);
    await tester.tap(find.byIcon(Icons.info_outline));
    await tester.pump();
    expect(value, '東');
    expect(find.byKey(const ValueKey('universal-text-input-dot-0')),
        findsOneWidget);
    expect(hintUses, 1);
    expect(
      universalTextInputStatus(
        value: value,
        correctValues: const ['東京', 'とうきょう'],
      ),
      UniversalTextInputStatus.correctPrefix,
    );

    await tester.tap(find.byIcon(Icons.info_outline));
    await tester.pump();

    expect(value, '東京');
    expect(hintUses, 2);
    expect(correctCallbacks, 1);
    expect(find.byType(RewardCheckBadge), findsOneWidget);
    expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isTrue);
  });

  testWidgets('reports the current text when focus is lost', (tester) async {
    var value = '';
    final lostWith = <String>[];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => UniversalTextInput(
              value: value,
              correctValues: const ['あう'],
              hintTooltip: 'Hint',
              onFocusLost: lostWith.add,
              onChanged: (nextValue) {
                // Like the exercises: unfocus on completion, before the
                // parent rebuilds with the new value.
                if (nextValue == 'あう') {
                  FocusManager.instance.primaryFocus?.unfocus();
                }
                setState(() => value = nextValue);
              },
            ),
          ),
        ),
      ),
    );

    await tester.enterText(find.byType(TextField), 'あ');
    await tester.pump();
    expect(lostWith, isEmpty);

    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pumpAndSettle();
    expect(lostWith, ['あう']);
  });
}
