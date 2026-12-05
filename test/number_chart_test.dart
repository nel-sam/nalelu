import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_block.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
    'number chart sections start expanded and retain the full Sino-Japanese range',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);
      final semantics = tester.ensureSemantics();

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('en', 'US'),
          localizationsDelegates: [
            LocalJsonLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          theme: naleluLightTheme,
          home: const NumberChart(),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.byType(GridView), findsNWidgets(2));
      expect(tester.getSize(find.byType(NumberBlock).first).width,
          tester.getSize(find.byType(NumberBlock).first).height);

      final nativeHeader = find.bySemanticsLabel('Native Numbers');
      await tester.tap(nativeHeader);
      await tester.pumpAndSettle();

      expect(find.byType(GridView), findsOneWidget);
      await tester.drag(find.byType(GridView), const Offset(0, -10000));
      await tester.pumpAndSettle();
      expect(find.text('100'), findsOneWidget);

      await tester.tap(find.text('Sino-Japanese Numbers'));
      await tester.pumpAndSettle();
      expect(find.byType(GridView), findsNothing);
      expect(tester.takeException(), isNull);
      semantics.dispose();
    },
  );
}
