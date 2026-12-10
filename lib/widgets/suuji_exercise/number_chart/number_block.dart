import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';

class NumberBlock extends StatelessWidget {
  final int digit;
  final List<FuriText> furiTexts;
  final Color tileColor;
  final Color digitColor;
  final Color textColor;

  const NumberBlock({
    super.key,
    required this.digit,
    required this.furiTexts,
    required this.tileColor,
    required this.digitColor,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: tileColor,
          boxShadow: [
            BoxShadow(
              // A darker shade of the tile.
              color: Color.alphaBlend(
                colorScheme.shadow.withValues(alpha: 0.35),
                tileColor,
              ),
              offset: const Offset(0, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  digit.toString(),
                  style: TextStyle(
                    color: digitColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                for (final furiText in furiTexts)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        furiText.furigana,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 9,
                          fontWeight: furiText.emphasize
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      Text(
                        furiText.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 22,
                          fontWeight: furiText.emphasize || furiText.boldText
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
