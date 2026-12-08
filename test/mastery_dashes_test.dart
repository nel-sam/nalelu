import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/mastery_dashes.dart';

void main() {
  List<Color?> segmentColors(WidgetTester tester) => tester
      .widgetList<Container>(find.byType(Container))
      .map((segment) => (segment.decoration! as BoxDecoration).color)
      .toList();

  testWidgets('fills the first completedCount segments', (tester) async {
    final theme = ThemeData.light();
    await tester.pumpWidget(MaterialApp(
      theme: theme,
      home: const MasteryDashes(completedCount: 2, total: 4),
    ));

    final colors = theme.colorScheme;
    expect(segmentColors(tester), [
      colors.primary,
      colors.primary,
      colors.outlineVariant,
      colors.outlineVariant,
    ]);
  });

  testWidgets('uses the given colors', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: MasteryDashes(
        completedCount: 1,
        total: 2,
        filledColor: Color(0xFF000001),
        emptyColor: Color(0xFF000002),
      ),
    ));

    expect(segmentColors(tester),
        [const Color(0xFF000001), const Color(0xFF000002)]);
  });
}
