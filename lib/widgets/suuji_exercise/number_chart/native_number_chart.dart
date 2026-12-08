import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/numbers.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_block.dart';

class NativeNumberChart extends StatelessWidget {
  const NativeNumberChart({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      sliver: SliverGrid.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 4,
          crossAxisSpacing: 4,
          mainAxisSpacing: 4,
          childAspectRatio: 1,
        ),
        itemCount: nativeNumberBank.length - 1,
        itemBuilder: (context, index) {
          final number = nativeNumberBank[index + 1];
          return NumberBlock(
            digit: number.digit,
            furiTexts: [
              FuriText(text: number.kanji, furigana: number.written),
            ],
            tileColor: colorScheme.primary,
            digitColor: colorScheme.onPrimary,
            textColor: colorScheme.onPrimary,
          );
        },
      ),
    );
  }
}
