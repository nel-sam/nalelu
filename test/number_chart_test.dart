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

      expect(find.byType(CustomScrollView), findsOneWidget);
      expect(tester.getSize(find.byType(NumberBlock).first).width,
          tester.getSize(find.byType(NumberBlock).first).height);

      final nativeHeader = find.bySemanticsLabel('Native Numbers');
      final sinoHeader = find.bySemanticsLabel('Sino-Japanese Numbers');
      final lastNativeTile = find.byType(NumberBlock).at(9);
      expect(
        tester.getTopLeft(sinoHeader).dy -
            tester.getBottomRight(lastNativeTile).dy,
        lessThan(64),
      );

      await tester.tap(nativeHeader);
      await tester.pumpAndSettle();

      expect(
        tester.getTopLeft(sinoHeader).dy -
            tester.getBottomRight(nativeHeader).dy,
        lessThan(64),
      );
      final sinoGrid = find.byType(GridView);
      final sinoTileSize = tester.getSize(find.byType(NumberBlock).last);
      final sinoGridWidget = tester.widget<GridView>(sinoGrid);
      final gridPadding = sinoGridWidget.padding! as EdgeInsets;
      final sinoGridHeight = tester.getSize(sinoGrid).height;
      final wholeVisibleRows =
          (sinoGridHeight - gridPadding.top + 4) / (sinoTileSize.height + 4);
      expect(wholeVisibleRows, closeTo(wholeVisibleRows.roundToDouble(), 0.01));
      expect(sinoGridHeight, greaterThan(sinoTileSize.height * 3));
      expect(
        tester.getBottomRight(find.byType(Scaffold)).dy -
            tester.getBottomRight(sinoGrid).dy,
        lessThan(sinoTileSize.height + 4),
      );

      await tester.drag(sinoGrid, const Offset(0, -10000));
      await tester.pumpAndSettle();
      expect(find.text('100'), findsOneWidget);

      await tester.tap(sinoHeader);
      await tester.pumpAndSettle();
      expect(find.byType(NumberBlock), findsNothing);
      expect(tester.takeException(), isNull);
      semantics.dispose();
    },
  );
}
