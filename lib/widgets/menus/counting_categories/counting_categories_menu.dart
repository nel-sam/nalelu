import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_category_tile.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_practice_mix_card.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';

/// Picks the counting categories for a session. The selection is saved, and
/// each category shows its recent % correct.
class CountingCategoriesMenu extends StatefulWidget {
  const CountingCategoriesMenu({super.key, this.store});

  /// Loaded from device storage when not given.
  final CountStudyStore? store;

  @override
  State<CountingCategoriesMenu> createState() => _CountingCategoriesMenuState();
}

class _CountingCategoriesMenuState extends State<CountingCategoriesMenu> {
  late final Future<CountStudyStore> _store;

  @override
  void initState() {
    super.initState();
    final store = widget.store;
    _store = store == null ? CountStudyStore.load() : Future.value(store);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
          child: Column(
            children: [
              _buildHeader(context),
              const SizedBox(height: 8),
              Expanded(
                child: FutureBuilder<CountStudyStore>(
                  future: _store,
                  builder: (context, snapshot) {
                    final store = snapshot.data;
                    if (snapshot.hasError) {
                      return Center(child: Text(NA.t('count_progress_error')));
                    }
                    if (store == null) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    return AnimatedBuilder(
                      animation: store,
                      builder: (context, _) => _buildContent(context, store),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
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
          child: Text(
            NA.t('counting'),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ),
      ],
    );
  }

  Widget _buildContent(BuildContext context, CountStudyStore store) {
    final selected = store.selectedCategories;
    return ListView(
      padding: const EdgeInsets.only(bottom: 16),
      children: [
        CountingPracticeMixCard(
          selectedCount: selected.length,
          totalCount: CountCategory.values.length,
          onStart: selected.isEmpty
              ? null
              : () => _startSession(context, store, selected),
        ),
        const SizedBox(height: 20),
        _buildCategoriesHeader(context, store),
        const SizedBox(height: 8),
        _buildTiles(store),
      ],
    );
  }

  Widget _buildCategoriesHeader(BuildContext context, CountStudyStore store) {
    final theme = Theme.of(context);
    final selectedCount = store.selectedCategories.length;
    final compact = TextButton.styleFrom(visualDensity: VisualDensity.compact);
    // One line when it fits; on narrow screens or with large text the
    // buttons move under the title instead of overflowing.
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          NA.t('counting_categories'),
          style: theme.textTheme.titleMedium?.copyWith(
            color: theme.colorScheme.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
        Wrap(
          children: [
            TextButton(
              onPressed: selectedCount == CountCategory.values.length
                  ? null
                  : () => store.setSelected(CountCategory.values.toSet()),
              style: compact,
              child: Text(NA.t('selectall')),
            ),
            TextButton(
              onPressed:
                  selectedCount == 0 ? null : () => store.setSelected({}),
              style: compact,
              child: Text(NA.t('clear')),
            ),
          ],
        ),
      ],
    );
  }

  /// Two columns; each row is as tall as its taller tile.
  Widget _buildTiles(CountStudyStore store) {
    const categories = CountCategory.values;
    return Column(
      children: [
        for (var index = 0; index < categories.length; index += 2) ...[
          if (index > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _buildTile(store, categories[index])),
                const SizedBox(width: 10),
                Expanded(
                  child: index + 1 < categories.length
                      ? _buildTile(store, categories[index + 1])
                      : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildTile(CountStudyStore store, CountCategory category) {
    final selected = store.isSelected(category);
    return CountingCategoryTile(
      key: ValueKey('counting-category-${category.key}'),
      symbol: category.symbol,
      name: NA.t(category.key),
      status: _statusText(store, category),
      selected: selected,
      onChanged: (value) {
        final next = store.selectedCategories.toSet();
        if (value) {
          next.add(category);
        } else {
          next.remove(category);
        }
        store.setSelected(next);
      },
    );
  }

  String _statusText(CountStudyStore store, CountCategory category) {
    final percent = store.percentCorrect(category);
    if (percent != null) {
      return NA.t('counting_percent_correct', inserts: [percent.toString()]);
    }
    return NA.t(
      store.answerCount(category) == 0
          ? 'counting_new'
          : 'counting_just_started',
    );
  }

  Future<void> _startSession(
    BuildContext context,
    CountStudyStore store,
    List<CountCategory> categories,
  ) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CountingExercise(store: store, categories: categories),
      ),
    );
  }
}
