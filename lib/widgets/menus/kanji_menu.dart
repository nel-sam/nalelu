import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/menus/kanji_progress/kanji_progress_dashboard.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise.dart';
import 'package:nalelu/widgets/menus/kanji_choose_menu.dart';

class KanjiMenu extends StatefulWidget {
  const KanjiMenu({super.key});

  @override
  State<KanjiMenu> createState() => _KanjiMenuState();
}

class _KanjiMenuState extends State<KanjiMenu> {
  late final Future<KanjiStudyStore> _storeFuture;

  @override
  void initState() {
    super.initState();
    _storeFuture = KanjiStudyStore.load();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<KanjiStudyStore>(
      future: _storeFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(child: Text(snapshot.error.toString())),
          );
        }
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        final store = snapshot.data!;
        return AnimatedBuilder(
          animation: store,
          builder: (context, _) => _buildPage(context, store),
        );
      },
    );
  }

  Widget _buildPage(BuildContext context, KanjiStudyStore store) {
    final colorScheme = Theme.of(context).colorScheme;
    final selectedItems = store.selectedItems;
    final reviewCount = selectedItems
        .where((item) =>
            store.statusFor(item.level, item.kanji.kanji) !=
            KanjiProgressStatus.newKanji)
        .length;
    final newCount = selectedItems.length - reviewCount;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              return SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      _KanjiPageHeader(
                        onBack: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(height: 20),
                      _TodaySessionCard(
                        selectedItems: selectedItems,
                        reviewCount: reviewCount,
                        newCount: newCount,
                        onStart: selectedItems.isEmpty
                            ? null
                            : () => _startSession(context, store),
                      ),
                      for (final level in store.enabledAvailableLevels) ...[
                        const SizedBox(height: 14),
                        _LevelProgressCard(
                          level: level,
                          store: store,
                        ),
                      ],
                      const SizedBox(height: 14),
                      _ChooseKanjiCard(
                        onTap: store.enabledAvailableLevels.isEmpty
                            ? null
                            : () => _openChooseKanji(context, store),
                      ),
                      const SizedBox(height: 20),
                      _LevelsRow(
                        levels: store.enabledAvailableLevels,
                        onAddLevel: () => _openLevelsSheet(context, store),
                      ),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _startSession(
    BuildContext context,
    KanjiStudyStore store,
  ) async {
    final items = store.createSessionItems();
    if (items.isEmpty) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KanjiExercise(
          studyItems: items,
          store: store,
        ),
      ),
    );
  }

  Future<void> _openChooseKanji(
    BuildContext context,
    KanjiStudyStore store,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KanjiChooseMenu(store: store),
      ),
    );
  }

  Future<void> _openLevelsSheet(
    BuildContext context,
    KanjiStudyStore store,
  ) async {
    final levels = await showModalBottomSheet<Set<KanjiLevel>>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => _StudyLevelsSheet(store: store),
    );
    if (levels != null) {
      await store.setEnabledLevels(levels);
    }
  }
}

class _KanjiPageHeader extends StatelessWidget {
  const _KanjiPageHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back),
          color: Theme.of(context).colorScheme.onSurface,
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        const SizedBox(width: 14),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              NA.t('kanji'),
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                  ),
            ),
          ],
        ),
      ],
    );
  }
}

class _TodaySessionCard extends StatelessWidget {
  const _TodaySessionCard({
    required this.selectedItems,
    required this.reviewCount,
    required this.newCount,
    required this.onStart,
  });

  final List<KanjiStudyItem> selectedItems;
  final int reviewCount;
  final int newCount;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final previewItems = selectedItems.take(6).toList();
    final overflowCount = selectedItems.length - previewItems.length;

    return NaHeroCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            NA.t('kanji_todays_session').toUpperCase(),
            style: theme.textTheme.labelLarge?.copyWith(
              color: colorScheme.inversePrimary,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            '${selectedItems.length} ${NA.t('kanji')}',
            style: theme.textTheme.headlineMedium?.copyWith(
              color: colorScheme.onInverseSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            spacing: 12,
            children: [
              _SessionCount(
                label: NA.t('kanji_to_review'),
                count: reviewCount,
                color: colorScheme.inversePrimary,
              ),
              _SessionCount(
                label: NA.t('kanji_new'),
                count: newCount,
                color: colorScheme.onInverseSurface,
              ),
            ],
          ),
          if (previewItems.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: [
                for (final item in previewItems)
                  Container(
                    constraints: const BoxConstraints(minWidth: 34),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color:
                          colorScheme.onInverseSurface.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      item.kanji.kanji,
                      textAlign: TextAlign.center,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colorScheme.onInverseSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                if (overflowCount > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 9,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: colorScheme.secondary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      '+$overflowCount',
                      style: theme.textTheme.labelMedium?.copyWith(
                        color: colorScheme.onSecondary,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onStart,
              icon: const Icon(Icons.arrow_forward),
              label: Text(NA.t('start')),
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.secondary,
                foregroundColor: colorScheme.onSecondary,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SessionCount extends StatelessWidget {
  const _SessionCount({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 9, color: color),
        const SizedBox(width: 5),
        Text(
          '$count $label',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onInverseSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

class _LevelProgressCard extends StatelessWidget {
  const _LevelProgressCard({
    required this.level,
    required this.store,
  });

  final KanjiLevel level;
  final KanjiStudyStore store;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final total = store.totalCountFor(level);
    final mastered = store.masteredCountFor(level);
    final learning = store.learningCountFor(level);
    final newCount = store.newCountFor(level);
    final completeRatio = total == 0 ? 0.0 : mastered / total;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(24),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        key: ValueKey('kanji-level-progress-${level.name}'),
        onTap: () => Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => KanjiProgressDashboard(level: level, store: store),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      NA.t('kanji_progress', inserts: [level.label]),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$total ${NA.t('kanji')}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: colorScheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      Icon(Icons.chevron_right, color: colorScheme.primary),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: completeRatio,
                  minHeight: 8,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 6,
                children: [
                  _ProgressCount(
                    count: mastered,
                    label: NA.t('kanji_mastered'),
                    color: colorScheme.primary,
                  ),
                  _ProgressCount(
                    count: learning,
                    label: NA.t('kanji_learning'),
                    color: colorScheme.secondary,
                  ),
                  _ProgressCount(
                    count: newCount,
                    label: NA.t('kanji_new'),
                    color: colorScheme.outlineVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressCount extends StatelessWidget {
  const _ProgressCount({
    required this.count,
    required this.label,
    required this.color,
  });

  final int count;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.square_rounded, size: 9, color: color),
        const SizedBox(width: 5),
        Text(
          '$count $label',
          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w500,
              ),
        ),
      ],
    );
  }
}

class _ChooseKanjiCard extends StatelessWidget {
  const _ChooseKanjiCard({
    required this.onTap,
  });

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            border: Border.all(color: colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.grid_view_rounded,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NA.t('kanji_choose'),
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      NA.t('kanji_choose_subtitle'),
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward, color: colorScheme.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelsRow extends StatelessWidget {
  const _LevelsRow({
    required this.levels,
    required this.onAddLevel,
  });

  final List<KanjiLevel> levels;
  final VoidCallback onAddLevel;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      runSpacing: 8,
      children: [
        Text(
          NA.t('kanji_levels'),
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w800,
              ),
        ),
        for (final level in levels)
          Chip(
            label: Text(level.label),
            backgroundColor: colorScheme.primary,
            labelStyle: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
            labelPadding: const EdgeInsets.symmetric(horizontal: 10),
            shape: const StadiumBorder(),
            visualDensity: VisualDensity.compact,
          ),
        OutlinedButton(
          onPressed: onAddLevel,
          style: OutlinedButton.styleFrom(
            foregroundColor: colorScheme.primary,
            side: BorderSide(color: colorScheme.outlineVariant),
            visualDensity: VisualDensity.compact,
          ),
          child: Text(NA.t('kanji_add_level')),
        ),
      ],
    );
  }
}

class _StudyLevelsSheet extends StatefulWidget {
  const _StudyLevelsSheet({required this.store});

  final KanjiStudyStore store;

  @override
  State<_StudyLevelsSheet> createState() => _StudyLevelsSheetState();
}

class _StudyLevelsSheetState extends State<_StudyLevelsSheet> {
  late final Set<KanjiLevel> _selectedLevels =
      Set.of(widget.store.enabledLevels);

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.viewInsetsOf(context).bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 38,
              height: 4,
              decoration: BoxDecoration(
                color: colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            NA.t('kanji_study_levels'),
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            NA.t('kanji_study_levels_description'),
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 14),
          for (final level in KanjiLevelDetails.available)
            _buildAvailableLevel(context, level),
          const SizedBox(height: 8),
          _buildComingSoon(context),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () =>
                  Navigator.of(context).pop(Set.of(_selectedLevels)),
              child: Text(NA.t('kanji_done')),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAvailableLevel(BuildContext context, KanjiLevel level) {
    final colorScheme = Theme.of(context).colorScheme;
    final mastered = widget.store.masteredCountFor(level);
    final progress = widget.store.learningCountFor(level) + mastered;
    final subtitle = progress == 0
        ? NA.t('kanji_not_started')
        : '${widget.store.totalCountFor(level)} ${NA.t('kanji')} · '
            '$mastered ${NA.t('kanji_mastered')}';

    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      value: _selectedLevels.contains(level),
      onChanged: (enabled) {
        setState(() {
          if (enabled) {
            _selectedLevels.add(level);
          } else {
            _selectedLevels.remove(level);
          }
        });
      },
      secondary: CircleAvatar(
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        child: Text(
          level.label,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      title: Text(
        'JLPT ${level.label}',
        style: Theme.of(context).textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w700,
            ),
      ),
      subtitle: Text(subtitle),
    );
  }

  Widget _buildComingSoon(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final comingSoonLevels = [
      KanjiLevel.n3.label,
      KanjiLevel.n2.label,
      KanjiLevel.n1.label,
    ].join(', ');

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(Icons.lock_outline, color: colorScheme.onSurfaceVariant),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  comingSoonLevels,
                  style: textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  NA.t('kanji_more_levels'),
                  style: textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Chip(
            label: Text(NA.t('kanji_coming_soon')),
            backgroundColor: colorScheme.primaryContainer,
            shape: StadiumBorder(),
            labelStyle: TextStyle(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w900,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}
