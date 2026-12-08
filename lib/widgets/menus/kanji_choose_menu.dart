import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise.dart';

enum _KanjiFilter { all, learning, newKanji, mastered }

class KanjiChooseMenu extends StatefulWidget {
  const KanjiChooseMenu({
    super.key,
    required this.store,
  });

  final KanjiStudyStore store;

  @override
  State<KanjiChooseMenu> createState() => _KanjiChooseMenuState();
}

class _KanjiChooseMenuState extends State<KanjiChooseMenu> {
  _KanjiFilter _filter = _KanjiFilter.all;
  late final Set<KanjiLevel> _expandedLevels = _initialExpandedLevels();

  Set<KanjiLevel> _initialExpandedLevels() {
    if (widget.store.hasSavedExpandedLevels) {
      return Set.of(widget.store.expandedLevels);
    }

    final lowestUnfinished = widget.store.lowestUnfinishedEnabledLevel;
    return lowestUnfinished == null ? {} : {lowestUnfinished};
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: widget.store,
      builder: (context, _) => _buildPage(context),
    );
  }

  Widget _buildPage(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final levels = widget.store.enabledAvailableLevels;
    final selectedCount = widget.store.selectedCount;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context, levels),
              const SizedBox(height: 12),
              _buildFilters(context),
              const SizedBox(height: 10),
              Expanded(
                child: levels.isEmpty
                    ? Center(
                        child: Text(NA.t('kanji_no_levels_enabled')),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            for (final level in levels) ...[
                              if (levels.length > 1)
                                _LevelSectionHeader(
                                  level: level,
                                  store: widget.store,
                                  expanded: _expandedLevels.contains(level),
                                  onToggleExpanded: () =>
                                      _toggleExpanded(level),
                                ),
                              if (levels.length > 1 &&
                                  !_expandedLevels.contains(level))
                                const SizedBox(height: 8),
                              if (levels.length == 1 ||
                                  _expandedLevels.contains(level))
                                _buildKanjiGrid(context, level),
                              if (levels.length > 1 &&
                                  _expandedLevels.contains(level))
                                const SizedBox(height: 10),
                            ],
                          ],
                        ),
                      ),
              ),
              SafeArea(
                top: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: selectedCount == 0
                          ? null
                          : () => _startSession(context),
                      icon: const Icon(Icons.arrow_forward),
                      label: Text(
                        '${NA.t('kanji_start_with')} $selectedCount '
                        '${NA.t('kanji')}',
                      ),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, List<KanjiLevel> levels) {
    final colorScheme = Theme.of(context).colorScheme;
    final theme = Theme.of(context);
    final levelLabels = levels.map((level) => level.label).join(' · ');

    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          color: colorScheme.onSurface,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                NA.t('kanji_choose'),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w900,
                ),
              ),
              Text(
                levelLabels,
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
        TextButton(
          onPressed: levels.isEmpty
              ? null
              : () => widget.store.clearEnabledSelections(),
          child: Text(NA.t('kanji_clear')),
        ),
      ],
    );
  }

  Widget _buildFilters(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _filterChip(
            context,
            filter: _KanjiFilter.all,
            label: NA.t('kanji_filter_all'),
          ),
          const SizedBox(width: 8),
          _filterChip(
            context,
            filter: _KanjiFilter.learning,
            label: NA.t('kanji_filter_learning'),
          ),
          const SizedBox(width: 8),
          _filterChip(
            context,
            filter: _KanjiFilter.newKanji,
            label: NA.t('kanji_filter_new'),
          ),
          const SizedBox(width: 8),
          _filterChip(
            context,
            filter: _KanjiFilter.mastered,
            label: NA.t('kanji_filter_mastered'),
          ),
        ],
      ),
    );
  }

  Widget _filterChip(
    BuildContext context, {
    required _KanjiFilter filter,
    required String label,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    final selected = _filter == filter;

    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => setState(() => _filter = filter),
      backgroundColor: colorScheme.surfaceContainerLowest,
      selectedColor: colorScheme.primary,
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: selected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
      ),
      side: BorderSide(
        color: selected ? colorScheme.primary : colorScheme.outlineVariant,
      ),
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildKanjiGrid(BuildContext context, KanjiLevel level) {
    final kanji = level.bank.where((item) {
      final status = widget.store.statusFor(level, item.kanji);
      return switch (_filter) {
        _KanjiFilter.all => true,
        _KanjiFilter.learning => status == KanjiProgressStatus.learning,
        _KanjiFilter.newKanji => status == KanjiProgressStatus.newKanji,
        _KanjiFilter.mastered => status == KanjiProgressStatus.mastered,
      };
    }).toList(growable: false);

    if (kanji.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Text(
          NA.t('kanji_no_matching_items'),
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.only(top: 8, bottom: 8),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 6,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
      ),
      itemCount: kanji.length,
      itemBuilder: (context, index) {
        final item = kanji[index];
        final selected = widget.store.isSelected(level, item.kanji);
        final status = widget.store.statusFor(level, item.kanji);

        return _KanjiTile(
          kanji: item.kanji,
          selected: selected,
          status: status,
          onTap: () => widget.store.setKanjiSelected(
            level,
            item.kanji,
            !selected,
          ),
        );
      },
    );
  }

  Future<void> _toggleExpanded(KanjiLevel level) async {
    setState(() {
      if (_expandedLevels.contains(level)) {
        _expandedLevels.remove(level);
      } else {
        _expandedLevels.add(level);
      }
    });
    await widget.store.setExpandedLevels(_expandedLevels);
  }

  Future<void> _startSession(BuildContext context) async {
    final items = widget.store.createSessionItems();
    if (items.isEmpty) return;

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => KanjiExercise(
          studyItems: items,
          store: widget.store,
        ),
      ),
    );
  }
}

class _LevelSectionHeader extends StatelessWidget {
  const _LevelSectionHeader({
    required this.level,
    required this.store,
    required this.expanded,
    required this.onToggleExpanded,
  });

  final KanjiLevel level;
  final KanjiStudyStore store;
  final bool expanded;
  final VoidCallback onToggleExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final selectedCount = store.selectedCountFor(level);
    final totalCount = store.totalCountFor(level);
    final masteredCount = store.masteredCountFor(level);
    final learningCount = store.learningCountFor(level);
    final allSelected = selectedCount == totalCount;
    final selectionValue = allSelected
        ? true
        : selectedCount == 0
            ? false
            : null;
    final progressSummary = masteredCount + learningCount == 0
        ? NA.t('kanji_not_started')
        : '$masteredCount ${NA.t('kanji_mastered')} · '
            '$learningCount ${NA.t('kanji_learning')}';

    return Material(
      color: colorScheme.surfaceContainerLowest,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
        decoration: BoxDecoration(
          border: Border.all(color: colorScheme.outlineVariant),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Row(
          children: [
            IconButton(
              onPressed: onToggleExpanded,
              tooltip: NA.t(
                expanded ? 'kanji_collapse_level' : 'kanji_expand_level',
              ),
              icon: Icon(
                expanded ? Icons.expand_less : Icons.chevron_right,
                color: colorScheme.primary,
              ),
            ),
            Expanded(
              child: InkWell(
                onTap: onToggleExpanded,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'JLPT ${level.label}',
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.onSurface,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        progressSummary,
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Text(
              '$selectedCount / $totalCount',
              style: theme.textTheme.labelMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(width: 4),
            Checkbox(
              tristate: true,
              value: selectionValue,
              onChanged: (value) => store.setAllSelected(
                level,
                value != false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _KanjiTile extends StatelessWidget {
  const _KanjiTile({
    required this.kanji,
    required this.selected,
    required this.status,
    required this.onTap,
  });

  final String kanji;
  final bool selected;
  final KanjiProgressStatus status;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final (backgroundColor, foregroundColor) = switch (status) {
      KanjiProgressStatus.mastered => (
          colorScheme.primary,
          colorScheme.onPrimary,
        ),
      KanjiProgressStatus.learning => (
          colorScheme.primaryContainer,
          colorScheme.onPrimaryContainer,
        ),
      KanjiProgressStatus.newKanji => (
          colorScheme.surfaceContainerLowest,
          colorScheme.onSurface,
        ),
    };

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            border: status == KanjiProgressStatus.newKanji
                ? Border.all(color: colorScheme.outlineVariant)
                : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              Center(
                child: Text(
                  kanji,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: foregroundColor,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
              if (selected)
                Positioned(
                  top: 1,
                  right: 1,
                  child: Icon(
                    Icons.check_circle,
                    size: 14,
                    color: status == KanjiProgressStatus.mastered
                        ? colorScheme.onPrimary
                        : colorScheme.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
