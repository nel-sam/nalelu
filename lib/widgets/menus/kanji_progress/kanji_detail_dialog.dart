import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/shared/kanji_phrase_card.dart';
import 'package:nalelu/widgets/shared/kanji_summary.dart';

/// Shows a kanji's summary with its full readings and, unless
/// [showExamples] is off, its example sentences with the readings filled in.
/// The exercise turns the examples off: they'd give its answers away.
Future<void> showKanjiDetailDialog({
  required BuildContext context,
  required Kanji kanji,
  required int masteryCount,
  required bool mastered,
  bool showTranslation = true,
  bool showExamples = true,
}) =>
    showDialog<void>(
      context: context,
      builder: (_) => KanjiDetailDialog(
        kanji: kanji,
        masteryCount: masteryCount,
        mastered: mastered,
        showTranslation: showTranslation,
        showExamples: showExamples,
      ),
    );

class KanjiDetailDialog extends StatelessWidget {
  const KanjiDetailDialog({
    super.key,
    required this.kanji,
    required this.masteryCount,
    required this.mastered,
    this.showTranslation = true,
    this.showExamples = true,
  });

  final Kanji kanji;
  final int masteryCount;
  final bool mastered;
  final bool showTranslation;
  final bool showExamples;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Dialog(
      backgroundColor: colorScheme.surface,
      surfaceTintColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(32)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Flexible(
              child: SingleChildScrollView(
                // Room for the star badge that sticks out of the kanji tile.
                padding: const EdgeInsets.only(top: 8, right: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    KanjiSummary(
                      kanji: kanji,
                      masteryCount: masteryCount,
                      showStar: mastered,
                      showTranslation: showTranslation,
                      fullReadings: true,
                    ),
                    if (showExamples && kanji.phraseAnswers.isNotEmpty) ...[
                      const SizedBox(height: 20),
                      Text(
                        NA.t('kanji_examples').toUpperCase(),
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 10),
                      for (final phrase in kanji.phraseAnswers) ...[
                        KanjiPhraseCard(
                          phrase: phrase,
                          revealAnswer: true,
                          answerColor: colorScheme.primary,
                        ),
                        const SizedBox(height: 10),
                      ],
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: FilledButton(
                onPressed: () => Navigator.of(context).pop(),
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  shape: const StadiumBorder(),
                ),
                child: Text(NA.t('kanji_done')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
