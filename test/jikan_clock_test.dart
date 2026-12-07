import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/clock.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('keeps clock colons still when reduced motion is enabled',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => MediaQuery(
            data: MediaQuery.of(context).copyWith(disableAnimations: true),
            child: const Scaffold(body: Clock(time: '01:02:03')),
          ),
        ),
      ),
    );
    await tester.pump();

    final colon = find.text(':').first;
    final opacity =
        find.ancestor(of: colon, matching: find.byType(Opacity)).first;
    expect(tester.widget<Opacity>(opacity).opacity, 1);

    await tester.pump(const Duration(seconds: 3));
    expect(tester.widget<Opacity>(opacity).opacity, 1);
  });
}
