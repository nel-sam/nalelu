import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_block.dart';

class SinoNumberChart extends StatelessWidget {
  const SinoNumberChart({
    super.key,
    this.fillAvailableSpace = false,
  });

  final bool fillAvailableSpace;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        const columns = 4;
        const visibleRows = 3;
        const crossAxisSpacing = 4.0;
        const mainAxisSpacing = 4.0;
        const horizontalPadding = 20.0;
        const verticalPadding = 8.0;
        final tileSize = (constraints.maxWidth -
                horizontalPadding * 2 -
                crossAxisSpacing * (columns - 1)) /
            columns;
        final calculatedRows = fillAvailableSpace
            ? ((constraints.maxHeight - verticalPadding + mainAxisSpacing) /
                    (tileSize + mainAxisSpacing))
                .floor()
            : visibleRows;
        final availableRows = calculatedRows < 1 ? 1 : calculatedRows;
        final rows = fillAvailableSpace ? availableRows : visibleRows;
        final viewportHeight =
            verticalPadding + tileSize * rows + mainAxisSpacing * (rows - 1);
        final chartHeight =
            fillAvailableSpace ? constraints.maxHeight : viewportHeight;

        return SizedBox(
          height: chartHeight,
          child: Align(
            alignment: Alignment.topCenter,
            child: SizedBox(
              height: viewportHeight,
              width: constraints.maxWidth,
              child: GridView.builder(
                padding: const EdgeInsets.only(
                  left: horizontalPadding,
                  top: verticalPadding,
                  right: horizontalPadding,
                ),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: columns,
                  crossAxisSpacing: crossAxisSpacing,
                  mainAxisSpacing: mainAxisSpacing,
                  childAspectRatio: 1,
                ),
                itemCount: 101,
                itemBuilder: (context, index) {
                  final number = NA.getSinoNumber(index);
                  return NumberBlock(
                    digit: number.digit,
                    furiTexts: [
                      FuriText(text: number.kanji, furigana: number.written),
                    ],
                    tileColor: colorScheme.inverseSurface,
                    digitColor: colorScheme.inversePrimary,
                    textColor: colorScheme.onInverseSurface,
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }
}
