import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';

/// A kanji example sentence on a card, with its translation and an optional
/// [footer] such as an answer input.
class KanjiPhraseCard extends StatelessWidget {
  const KanjiPhraseCard({
    super.key,
    required this.phrase,
    this.showFurigana = true,
    this.showTranslation = true,
    this.revealAnswer = false,
    this.answerColor,
    this.footer,
  });

  final PhraseAnswer phrase;
  final bool showFurigana;
  final bool showTranslation;

  /// Fills in the reading being practiced and colors it [answerColor].
  final bool revealAnswer;
  final Color? answerColor;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final footer = this.footer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          FuriganaText(
            fontSize: 19,
            textColor: colorScheme.onSurface,
            showFurigana: showFurigana,
            furiTexts: phrase.phraseParts,
            isCorrect: revealAnswer,
            answer: phrase.answer,
            correctColor: answerColor,
          ),
          if (showTranslation) ...[
            const SizedBox(height: 2),
            Text(
              phrase.translation,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          if (footer != null) ...[
            const SizedBox(height: 10),
            footer,
          ],
        ],
      ),
    );
  }
}
