import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_block.dart';

class SinoNumberChart extends StatelessWidget {
  const SinoNumberChart({super.key});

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
        final viewportHeight = tileSize * visibleRows +
            mainAxisSpacing * (visibleRows - 1) +
            verticalPadding * 2;

        return SizedBox(
          height: viewportHeight,
          child: GridView.builder(
            padding: const EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: verticalPadding,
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
                tileColor: colorScheme.onSecondary,
                digitColor: colorScheme.secondary,
                textColor: colorScheme.onPrimary,
              );
            },
          ),
        );
      },
    );
  }
}
