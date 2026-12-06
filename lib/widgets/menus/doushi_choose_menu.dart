import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/doushi/doushi_session_builder.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/shared/settings_screen.dart';

class DoushiChooseMenu extends StatefulWidget {
  const DoushiChooseMenu({
    super.key,
    required this.store,
  });

  final DoushiStudyStore store;

  @override
  State<DoushiChooseMenu> createState() => _DoushiChooseMenuState();
}

class _DoushiChooseMenuState extends State<DoushiChooseMenu> {
  final _sessionBuilder = DoushiSessionBuilder();
  late DoushiStudyStore _store;
  late DoushiSessionFilters _filters;
  late DoushiSessionPlan _plan;

  @override
  void initState() {
    super.initState();
    _store = widget.store;
    _filters = DoushiSessionFilters.chooseDefaults();
    _plan = _sessionBuilder.createPlan(_store, filters: _filters);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 8),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildSectionLabel(context, 'doushi_type'),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 8,
                        runSpacing: 4,
                        children: [
                          for (final type in DoushiVerbType.values)
                            _buildTypeChip(context, type),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        NA.t('doushi_keep_one_type'),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildEndingHeader(context),
                      const SizedBox(height: 4),
                      Wrap(
                        spacing: 6,
                        runSpacing: 4,
                        children: [
                          for (final ending in VerbEndingType.values)
                            _buildEndingChip(context, ending),
                        ],
                      ),
                      const SizedBox(height: 12),
                      _buildSectionLabel(context, 'doushi_status'),
                      const SizedBox(height: 4),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            for (final status in DoushiStatusFilter.values) ...[
                              _buildStatusChip(context, status),
                              const SizedBox(width: 8),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      _buildPreviewCard(context),
                      // TODO: Reintroduce once we have redesigned the individual picker
                      // Center(
                      //   child: TextButton.icon(
                      //     onPressed: () => _openIndividualPicker(context),
                      //     icon: const Icon(Icons.format_list_bulleted),
                      //     label: Text(NA.t('doushi_pick_individually')),
                      //   ),
                      // ),
                      // const SizedBox(height: 4),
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
                      onPressed: _plan.verbs.isEmpty
                          ? null
                          : () => _startSession(context),
                      icon: const Icon(Icons.arrow_forward),
                      label: Text(
                        '${NA.t('doushi_start_with')} ${_plan.verbs.length} '
                        '${NA.t('doushi_verb_count')}',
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
            NA.t('doushi_choose_verbs'),
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w900,
                ),
          ),
        ),
        TextButton(
          onPressed: _resetFilters,
          child: Text(NA.t('doushi_reset')),
        ),
      ],
    );
  }

  Widget _buildSectionLabel(BuildContext context, String key) {
    final theme = Theme.of(context);
    return Text(
      NA.t(key).toUpperCase(),
      style: theme.textTheme.labelLarge?.copyWith(
        color: theme.colorScheme.onPrimaryContainer,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
      ),
    );
  }

  Widget _buildTypeChip(BuildContext context, DoushiVerbType type) {
    final colorScheme = Theme.of(context).colorScheme;
    final selected = _filters.types.contains(type);

    return ChoiceChip(
      label: Text(
        NA.t(type == DoushiVerbType.regular
            ? 'doushi_regular'
            : 'doushi_irregular'),
      ),
      selected: selected,
      onSelected: (value) {
        if (selected && _filters.types.length == 1) return;
        final types = Set<DoushiVerbType>.of(_filters.types);
        if (value) {
          types.add(type);
        } else {
          types.remove(type);
        }
        _updateFilters(_filters.copyWith(types: types));
      },
      backgroundColor: colorScheme.surfaceContainerLow,
      selectedColor: colorScheme.primary,
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: selected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
      ),
      side: BorderSide(
        color: selected ? colorScheme.primary : colorScheme.outline,
      ),
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildEndingHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 8,
      children: [
        Text(
          NA.t('doushi_ending').toUpperCase(),
          style: theme.textTheme.labelLarge?.copyWith(
            color: colorScheme.onPrimaryContainer,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.8,
          ),
        ),
        Text(
          NA.t('doushi_ending_description'),
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }

  Widget _buildEndingChip(BuildContext context, VerbEndingType ending) {
    final colorScheme = Theme.of(context).colorScheme;
    final selected = _filters.endings.contains(ending);
    final label = _endingLabel(ending);

    return ChoiceChip(
      label: Text(
        label,
        textAlign: TextAlign.center,
      ),
      selected: selected,
      onSelected: (value) {
        final endings = Set<VerbEndingType>.of(_filters.endings);
        if (value) {
          endings.add(ending);
        } else {
          endings.remove(ending);
        }
        _updateFilters(_filters.copyWith(endings: endings));
      },
      backgroundColor: colorScheme.surfaceContainerLow,
      selectedColor: colorScheme.primary,
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: selected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
        height: 1.05,
      ),
      side: BorderSide(
        color: selected ? colorScheme.primary : colorScheme.outline,
      ),
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildStatusChip(BuildContext context, DoushiStatusFilter status) {
    final colorScheme = Theme.of(context).colorScheme;
    final selected = _filters.status == status;

    return ChoiceChip(
      label: Text(NA.t(_statusLabelKey(status))),
      selected: selected,
      onSelected: (_) => _updateFilters(_filters.copyWith(status: status)),
      backgroundColor: colorScheme.surfaceContainerLow,
      selectedColor: colorScheme.primary,
      shape: const StadiumBorder(),
      labelStyle: TextStyle(
        color: selected ? colorScheme.onPrimary : colorScheme.onSurfaceVariant,
        fontWeight: FontWeight.w700,
      ),
      side: BorderSide(
        color: selected ? colorScheme.primary : colorScheme.outline,
      ),
      visualDensity: VisualDensity.compact,
    );
  }

  Widget _buildPreviewCard(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final previewVerbs = _plan.verbs.take(20).toList();
    final overflow = _plan.matchingCount - previewVerbs.length;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_plan.matchingCount} ${NA.t('doushi_verbs_match')}',
              style: theme.textTheme.titleSmall?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w800,
              ),
            ),
            if (previewVerbs.isEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  NA.t('doushi_no_matching_verbs'),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              )
            else ...[
              const SizedBox(height: 10),
              Wrap(
                spacing: 6,
                runSpacing: 6,
                children: [
                  for (final verb in previewVerbs)
                    Container(
                      constraints: const BoxConstraints(minWidth: 42),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: colorScheme.secondaryContainer,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        verb.infinitive,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.titleSmall?.copyWith(
                          color: colorScheme.onSecondaryContainer,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  if (overflow > 0)
                    Material(
                      color: colorScheme.onSecondary,
                      borderRadius: BorderRadius.circular(10),
                      child: InkWell(
                        key: const ValueKey('doushi-overflow-button'),
                        onTap: () => _showRemainingVerbs(
                          context,
                          _plan.verbs.toList(),
                        ),
                        borderRadius: BorderRadius.circular(10),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          child: Text(
                            '+$overflow',
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colorScheme.onPrimary,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _showRemainingVerbs(
    BuildContext context,
    List<Doushi> verbs,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) {
        final theme = Theme.of(context);
        final colorScheme = theme.colorScheme;

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                NA.t('doushi_all_verbs'),
                style: theme.textTheme.titleLarge?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 16),
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.sizeOf(context).height * 0.65,
                ),
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      for (final verb in verbs)
                        Container(
                          constraints: const BoxConstraints(minWidth: 42),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: colorScheme.secondaryContainer,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            verb.infinitive,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleSmall?.copyWith(
                              color: colorScheme.onSecondaryContainer,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _endingLabel(VerbEndingType ending) => switch (ending) {
        VerbEndingType.u => '-u',
        VerbEndingType.tsu => '-tsu',
        VerbEndingType.ku => '-ku',
        VerbEndingType.gu => '-gu',
        VerbEndingType.su => '-su',
        VerbEndingType.bu => '-bu',
        VerbEndingType.mu => '-mu',
        VerbEndingType.aru => '-aru',
        VerbEndingType.uru => '-uru',
        VerbEndingType.oru => '-oru',
        VerbEndingType.iru => '-iru',
        VerbEndingType.eru => '-eru',
        VerbEndingType.nu => '-nu',
        VerbEndingType.iruGodan => '-iru godan',
        VerbEndingType.eruGodan => '-eru godan',
        VerbEndingType.ru => '-ru',
      };

  String _statusLabelKey(DoushiStatusFilter status) => switch (status) {
        DoushiStatusFilter.all => 'kanji_filter_all',
        DoushiStatusFilter.review => 'doushi_filter_review',
        DoushiStatusFilter.newVerbs => 'kanji_filter_new',
        DoushiStatusFilter.mastered => 'kanji_filter_mastered',
      };

  void _updateFilters(DoushiSessionFilters filters) {
    setState(() {
      _filters = filters;
      _plan = _sessionBuilder.createPlan(
        _store,
        filters: _filters,
      );
    });
  }

  void _resetFilters() {
    _updateFilters(DoushiSessionFilters.chooseDefaults());
  }

  Future<void> _openIndividualPicker(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SettingsScreen(
          exerciseType: ExerciseType.doushi,
        ),
      ),
    );
    await _refreshProgress();
  }

  Future<void> _startSession(BuildContext context) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DoushiExercise(
          selectedVerbs: List.of(_plan.verbs),
          verbShuffle: false,
        ),
      ),
    );
    await _refreshProgress();
  }

  Future<void> _refreshProgress() async {
    try {
      final store = await DoushiStudyStore.load();
      if (!mounted) return;
      setState(() {
        _store = store;
        _plan = _sessionBuilder.createPlan(_store, filters: _filters);
      });
    } on Exception {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(NA.t('doushi_progress_load_error'))),
      );
    }
  }
}
