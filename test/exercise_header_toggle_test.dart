import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/exercise_header_toggle.dart';

void main() {
  testWidgets('renders selected state and invokes the toggle callback',
      (tester) async {
    var togglePressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: ExerciseHeaderToggle(
            label: 'EN',
            tooltip: 'Show translations',
            isSelected: true,
            onPressed: () => togglePressed = true,
          ),
        ),
      ),
    );

    expect(find.text('EN'), findsOneWidget);
    final toggleMaterial = tester.widget<Material>(
      find
          .ancestor(
            of: find.text('EN'),
            matching: find.byType(Material),
          )
          .first,
    );
    expect(toggleMaterial.color, ThemeData().colorScheme.primary);

    await tester.tap(find.byTooltip('Show translations'));
    expect(togglePressed, isTrue);
  });
}
