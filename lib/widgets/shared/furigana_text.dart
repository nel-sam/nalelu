import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nrs_flutter_lib/constants.dart';

class FuriganaText extends StatelessWidget {
  final double fontSize;
  final List<FuriText> furiTexts;
  final Color? textColor;
  final bool showFurigana;
  final bool isCorrect;
  final String answer;
  final bool boldText;
  final Color? correctColor;

  const FuriganaText({
    super.key,
    required this.furiTexts,
    this.fontSize = FONT_SIZE,
    this.textColor,
    this.showFurigana = true,
    this.isCorrect = false,
    this.answer = '',
    this.boldText = false,
    this.correctColor,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final successColor = correctColor ?? colorScheme.tertiary;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        for (var i in furiTexts)
          if (i.text == '\n')
            SizedBox(
                // Force line break
                height: fontSize * 0.2,
                width: double.infinity)
          else
            Column(
              mainAxisSize: MainAxisSize.max,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  showFurigana
                      ? i.furigana == '？' && isCorrect
                          ? subtractChars(answer, furiTexts)
                          : i.furigana
                      : '',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    letterSpacing: 4 - i.furigana.length < 0
                        ? 0
                        : (4 - i.furigana.length).toDouble(),
                    fontSize: fontSize * 0.5,
                    fontWeight:
                        i.emphasize ? FontWeight.bold : FontWeight.normal,
                    color: i.emphasize
                        ? isCorrect
                            ? successColor
                            : colorScheme.primary
                        : textColor,
                  ),
                ),
                Transform.translate(
                  offset: const Offset(0, -5),
                  child: Text(
                    i.text,
                    softWrap: true,
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      fontSize: fontSize * 1.1,
                      fontWeight: i.emphasize || i.boldText
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: i.emphasize
                          ? isCorrect
                              ? successColor
                              : colorScheme.primary
                          : textColor,
                    ),
                  ),
                ),
              ],
            )
      ],
    );
  }

  String subtractChars(String answer, List<FuriText> furigana) {
    var result = answer;
    RegExp regex;
    for (var i in furiTexts) {
      if (i.emphasize) {
        if (i.furigana == '') {
          regex = RegExp(i.text, multiLine: true);
        } else {
          regex = RegExp(i.furigana, multiLine: true);
        }
        result = result.replaceFirst(regex, '');
      }
    }
    return result;
  }
}
