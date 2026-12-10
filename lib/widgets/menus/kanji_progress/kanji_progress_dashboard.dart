import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/menus/kanji_progress/kanji_detail_dialog.dart';
import 'package:nalelu/widgets/shared/kanji_tile.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nalelu/widgets/shared/na_section_header.dart';

/// A level's kanji grouped by progress: learning, mastered, then new. Each
/// group collapses, and tapping a kanji opens its details.
class KanjiProgressDashboard extends StatefulWidget {
  const KanjiProgressDashboard({
    super.key,
    required this.level,
    required this.store,
  });

  final KanjiLevel level;
  final KanjiStudyStore store;

  @override
  State<KanjiProgressDashboard> createState() => _KanjiProgressDashboardState();
}

class _KanjiProgressDashboardState extends State<KanjiProgressDashboard> {
  static const _sectionOrder = [
    KanjiProgressStatus.learning,
    KanjiProgressStatus.mastered,
    KanjiProgressStatus.newKanji,
  ];

  final Set<KanjiProgressStatus> _collapsed = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
              child: NaPageHeader(
                title: NA.t('kanji_progress', inserts: [widget.level.label]),
              ),
            ),
            Expanded(
              child: ListenableBuilder(
                listenable: widget.store,
                builder: (context, _) => CustomScrollView(
                  slivers: [
                    for (final status in _sectionOrder)
                      ..._buildSection(status),
                    const SliverToBoxAdapter(child: SizedBox(height: 24)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _buildSection(KanjiProgressStatus status) {
    final colorScheme = Theme.of(context).colorScheme;
    final kanji = widget.level.bank
        .where((item) =>
            widget.store.statusFor(widget.level, item.kanji) == status)
        .toList(growable: false);
    final expanded = !_collapsed.contains(status);

    return [
      SliverToBoxAdapter(
        child: NaSectionHeader(
          key: ValueKey('kanji-progress-section-${status.name}'),
          title: NA.t(_titleKey(status)),
          // New tiles are an outlined surface, so use the outline to show it.
          indicatorColor: status == KanjiProgressStatus.newKanji
              ? colorScheme.outline
              : KanjiTile.colorsFor(colorScheme, status).$1,
          count: kanji.length,
          expanded: expanded,
          onPressed: () => setState(() {
            if (!_collapsed.remove(status)) _collapsed.add(status);
          }),
        ),
      ),
      if (expanded)
        if (kanji.isEmpty)
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
              child: Text(
                NA.t('kanji_section_empty'),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
              ),
            ),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            sliver: SliverGrid.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: kanji.length,
              itemBuilder: (context, index) => KanjiTile(
                key: ValueKey('kanji-progress-tile-${kanji[index].kanji}'),
                kanji: kanji[index].kanji,
                translation: kanji[index].translation,
                status: status,
                onTap: () => _showDetails(kanji[index], status),
              ),
            ),
          ),
    ];
  }

  Future<void> _showDetails(Kanji kanji, KanjiProgressStatus status) =>
      showKanjiDetailDialog(
        context: context,
        kanji: kanji,
        masteryCount: widget.store
            .completedPracticeCount(widget.level, kanji.kanji)
            .clamp(0, masteryThreshold),
        mastered: status == KanjiProgressStatus.mastered,
      );

  static String _titleKey(KanjiProgressStatus status) => switch (status) {
        KanjiProgressStatus.learning => 'kanji_filter_learning',
        KanjiProgressStatus.mastered => 'kanji_filter_mastered',
        KanjiProgressStatus.newKanji => 'kanji_filter_new',
      };
}
