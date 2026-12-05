import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_block.dart';

class SinoNumberChart extends StatelessWidget {
  const SinoNumberChart({super.key});

  @override
  Widget build(BuildContext context) => SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        sliver: SliverGrid.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            crossAxisSpacing: 4,
            mainAxisSpacing: 4,
            childAspectRatio: 1,
          ),
          itemCount: 101,
          itemBuilder: (context, index) {
            final number = NA.getSinoNumber(index);
            return NumberBlock(
              digit: number.digit,
              furiTexts: [
                FuriText(text: number.kanji, furigana: number.written)
              ],
              isSino: true,
            );
          },
        ),
      );
}
