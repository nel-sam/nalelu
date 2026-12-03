import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';

class ChartRow extends StatelessWidget {
  const ChartRow({
    super.key,
    required this.label,
    required this.positiveFuriText,
    required this.negativeFuriText,
  });

  final String label;
  final List<FuriText> positiveFuriText;
  final List<FuriText> negativeFuriText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      constraints: const BoxConstraints(minHeight: 112),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.shadow.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 16, 2),
            child: Text(
              label,
              style: TextStyle(
                color: theme.colorScheme.primary,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _ChartConjugation(
                    label: NA.t('positive').toUpperCase(),
                    furiText: positiveFuriText,
                  ),
                ),
                Container(
                  width: 1,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  color: theme.colorScheme.outlineVariant,
                ),
                Expanded(
                  child: _ChartConjugation(
                    label: NA.t('negative').toUpperCase(),
                    furiText: negativeFuriText,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ChartConjugation extends StatelessWidget {
  const _ChartConjugation({
    required this.label,
    required this.furiText,
  });

  final String label;
  final List<FuriText> furiText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 8, 10),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: theme.colorScheme.onSurfaceVariant,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 0.8,
            ),
          ),
          const SizedBox(height: 2),
          FuriganaText(
            fontSize: 13,
            textColor: theme.colorScheme.onSurface,
            furiTexts: furiText,
          ),
        ],
      ),
    );
  }
}

class VerbChart extends StatelessWidget {
  final Doushi doushi;

  const VerbChart({
    super.key,
    required this.doushi,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final heroColor = theme.brightness == Brightness.dark
        ? theme.colorScheme.primary
        : theme.colorScheme.onPrimaryContainer;
    final heroBorderColor = theme.brightness == Brightness.dark
        ? theme.colorScheme.secondary
        : theme.colorScheme.primary;
    final titleFuriText = JWord(
      kanjiWord: doushi.infinitive,
      kanaWord: doushi.infinitiveFurigana,
    ).toFuriTexts();

    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        elevation: 0,
        toolbarHeight: 72,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          color: theme.colorScheme.onSurface,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        titleSpacing: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              NA.t('verbChart'),
              style: TextStyle(
                color: theme.colorScheme.onSurface,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '動詞',
              style: TextStyle(
                color: theme.colorScheme.primary,
                fontSize: 12,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),
          ],
        ),
      ),
      body: CustomScrollView(
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                Container(
                  height: 116,
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: heroColor,
                    borderRadius: BorderRadius.circular(30),
                    border: Border(
                      bottom: BorderSide(
                        color: heroBorderColor,
                        width: 8,
                      ),
                    ),
                  ),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        FuriganaText(
                          fontSize: 26,
                          textColor: theme.colorScheme.secondary,
                          furiTexts: [
                            for (final item in titleFuriText)
                              FuriText(
                                text: item.text,
                                furigana: item.furigana,
                              ),
                          ],
                        ),
                        Transform.translate(
                          offset: const Offset(0, -5),
                          child: Text(
                            doushi.translation,
                            style: TextStyle(
                              color: theme.colorScheme.onSecondary,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                ChartRow(
                  label: NA.t('present'),
                  positiveFuriText: doushi.casual.present.toFuriTexts(),
                  negativeFuriText: doushi.casual.negative.toFuriTexts(),
                ),
                const SizedBox(height: 16),
                ChartRow(
                  label: NA.t('past'),
                  positiveFuriText: doushi.casual.pastSimple.toFuriTexts(),
                  negativeFuriText: doushi.casual.negativePast.toFuriTexts(),
                ),
                if (doushi.casual.presentProgressive.kanaWord.isNotEmpty ||
                    doushi.casual.negativePresentProgressive.kanaWord
                        .isNotEmpty) ...[
                  const SizedBox(height: 16),
                  ChartRow(
                    label: NA.t('presentProgressive'),
                    positiveFuriText:
                        doushi.casual.presentProgressive.toFuriTexts(),
                    negativeFuriText:
                        doushi.casual.negativePresentProgressive.toFuriTexts(),
                  ),
                ],
                const SizedBox(height: 16),
                ChartRow(
                  label: NA.t('teform'),
                  positiveFuriText: doushi.casual.teForm.toFuriTexts(),
                  negativeFuriText: doushi.casual.negativeTeForm.toFuriTexts(),
                ),
              ]),
            ),
          ),
        ],
      ),
    );
  }
}
