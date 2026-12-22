import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/hide_while_typing.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/menus/doushi_pick_verbs/doushi_verb_group_card.dart';
import 'package:nalelu/widgets/menus/verb_ending_label.dart';

/// Lets the learner hand-pick the verbs for a session from every verb, with
/// a search to narrow the list and how many verbs the Choose verbs filters
/// matched for reference.
class DoushiPickVerbsMenu extends StatefulWidget {
  const DoushiPickVerbsMenu({
    super.key,
    required this.store,
    required this.matchingVerbs,
    this.bank,
  });

  final DoushiStudyStore store;

  /// Verbs matching the filters on the Choose verbs screen; only their count
  /// is shown.
  final List<Doushi> matchingVerbs;

  /// All verbs. Defaults to [doushiBank].
  final List<Doushi>? bank;

  @override
  State<DoushiPickVerbsMenu> createState() => _DoushiPickVerbsMenuState();
}

class _DoushiPickVerbsMenuState extends State<DoushiPickVerbsMenu> {
  final _searchController = TextEditingController();
  final _selected = <String>{};
  final _collapsed = <VerbEndingType>{};
  String _query = '';

  List<Doushi> get _bank => widget.bank ?? doushiBank;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Every verb in bank order, narrowed by the search.
  List<Doushi> get _visibleVerbs => _bank.where(_matchesQuery).toList();

  bool get _isSearching => _query.trim().isNotEmpty;

  bool _matchesQuery(Doushi verb) {
    final query = _query.trim().toLowerCase();
    if (query.isEmpty) return true;
    return verb.infinitive.contains(query) ||
        verb.infinitiveFurigana.contains(query) ||
        verb.translation.toLowerCase().contains(query);
  }

  void _setSelected(Iterable<Doushi> verbs, bool selected) {
    setState(() {
      for (final verb in verbs) {
        if (selected) {
          _selected.add(verb.infinitive);
        } else {
          _selected.remove(verb.infinitive);
        }
      }
    });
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
              const SizedBox(height: 12),
              _buildSearch(context),
              const SizedBox(height: 8),
              _buildMatchingCount(context),
              const SizedBox(height: 8),
              Expanded(
                // Mastery dashes update after a session.
                child: AnimatedBuilder(
                  animation: widget.store,
                  builder: (context, _) => _buildGroups(context),
                ),
              ),
              // Searching needs the room; Start is back once the keyboard closes.
              HideWhileTyping(child: _buildStartButton(context)),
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
            NA.t('doushi_pick_verbs'),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ),
        TextButton(
          // Selects what the list shows, so only the results while searching.
          onPressed: _visibleVerbs.every(
            (verb) => _selected.contains(verb.infinitive),
          )
              ? null
              : () => _setSelected(_visibleVerbs, true),
          child: Text(NA.t('selectall')),
        ),
        TextButton(
          onPressed: _selected.isEmpty ? null : () => setState(_selected.clear),
          child: Text(NA.t('clear')),
        ),
      ],
    );
  }

  Widget _buildSearch(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(28),
      borderSide: BorderSide(color: colorScheme.outlineVariant, width: 1.5),
    );
    return TextField(
      controller: _searchController,
      onChanged: (value) => setState(() => _query = value),
      autocorrect: false,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: NA.t('doushi_search_verbs'),
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _query.isEmpty
            ? null
            : IconButton(
                tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                icon: const Icon(Icons.close),
                onPressed: () {
                  _searchController.clear();
                  setState(() => _query = '');
                },
              ),
        filled: true,
        fillColor: colorScheme.surfaceContainerLow,
        border: border,
        enabledBorder: border,
        focusedBorder: border.copyWith(
          borderSide: BorderSide(color: colorScheme.primary, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildMatchingCount(BuildContext context) {
    final theme = Theme.of(context);
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Text(
          NA.t(
            'doushi_filters_match_count',
            inserts: [widget.matchingVerbs.length.toString()],
          ),
          style: theme.textTheme.labelMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildGroups(BuildContext context) {
    final visible = _visibleVerbs;
    if (visible.isEmpty) {
      return Center(
        child: Text(
          NA.t('doushi_no_search_results'),
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
        ),
      );
    }

    final groups = [
      for (final ending in VerbEndingType.values)
        (
          ending: ending,
          verbs:
              visible.where((verb) => verb.verbEndingType == ending).toList(),
        ),
    ].where((group) => group.verbs.isNotEmpty).toList();

    return ListView.separated(
      padding: const EdgeInsets.only(bottom: 12),
      itemCount: groups.length,
      separatorBuilder: (_, __) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final group = groups[index];
        return DoushiVerbGroupCard(
          key: ValueKey('doushi-pick-group-${group.ending.name}'),
          label: verbEndingLabel(group.ending),
          verbs: group.verbs,
          // Search results always show, so a collapsed group can't hide them.
          expanded: _isSearching || !_collapsed.contains(group.ending),
          onExpandedChanged: _isSearching
              ? null
              : (expanded) => setState(() {
                    if (expanded) {
                      _collapsed.remove(group.ending);
                    } else {
                      _collapsed.add(group.ending);
                    }
                  }),
          isSelected: (verb) => _selected.contains(verb.infinitive),
          completedCountFor: (verb) =>
              widget.store.completedPracticeCount(verb.infinitive),
          onVerbChanged: (verb, selected) => _setSelected([verb], selected),
          onGroupChanged: (selected) => _setSelected(group.verbs, selected),
        );
      },
    );
  }

  Widget _buildStartButton(BuildContext context) {
    final count = _selected.length;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: SizedBox(
          width: double.infinity,
          child: FilledButton.icon(
            onPressed: count == 0 ? null : () => _startSession(context),
            icon: const Icon(Icons.arrow_forward),
            label: Text(
              '${NA.t('doushi_start_with')} $count '
              '${NA.t('doushi_verb_count')}',
            ),
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _startSession(BuildContext context) async {
    FocusManager.instance.primaryFocus?.unfocus();
    final verbs =
        _bank.where((verb) => _selected.contains(verb.infinitive)).toList();
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DoushiExercise(
          // Every picked verb, in rounds shaped like the ready-made session.
          selectedVerbs: widget.store.session(
            verbs,
            (verb) => verb.infinitive,
            explicit: true,
          ),
          store: widget.store,
        ),
      ),
    );
  }
}
