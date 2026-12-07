import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/doushi/doushi_session_builder.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/menus/doushi_choose_menu.dart';

class DoushiMenu extends StatefulWidget {
  const DoushiMenu({
    super.key,
    this.store,
  });

  final DoushiStudyStore? store;

  @override
  State<DoushiMenu> createState() => _DoushiMenuState();
}

class _DoushiMenuState extends State<DoushiMenu> {
  final _sessionBuilder = DoushiSessionBuilder();
  late Future<_DoushiMenuData> _dataFuture;

  @override
  void initState() {
    super.initState();
    _dataFuture = _loadData();
  }

  Future<_DoushiMenuData> _loadData() async {
    final store = widget.store ?? await DoushiStudyStore.load();
    return _DoushiMenuData(
      store: store,
      plan: _sessionBuilder.createPlan(store),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_DoushiMenuData>(
      future: _dataFuture,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _buildError(context);
        }
        final data = snapshot.data;
        if (data == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return _buildPage(context, data);
      },
    );
  }

  Widget _buildError(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  NA.t('doushi_progress_load_error'),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => setState(() => _dataFuture = _loadData()),
                  child: Text(NA.t('retry')),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPage(BuildContext context, _DoushiMenuData data) {
    return AnimatedBuilder(
      animation: data.store,
      builder: (context, _) => _buildPageContent(context, data),
    );
  }

  Widget _buildPageContent(BuildContext context, _DoushiMenuData data) {
    final colorScheme = Theme.of(context).colorScheme;
    final statuses = {
      for (final verb in doushiBank)
        verb.infinitive: data.store.statusFor(verb.infinitive),
    };
    final masteredCount = statuses.values
        .where((status) => status == DoushiProgressStatus.mastered)
        .length;
    final learningCount = statuses.values
        .where((status) => status == DoushiProgressStatus.learning)
        .length;
    final newCount = statuses.values
        .where((status) => status == DoushiProgressStatus.newVerb)
        .length;
    final reviewCount = data.plan.verbs
        .where((verb) =>
            data.store.statusFor(verb.infinitive) !=
            DoushiProgressStatus.newVerb)
        .length;
    final sessionNewCount = data.plan.verbs.length - reviewCount;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _PageHeader(onBack: () => Navigator.of(context).maybePop()),
              const SizedBox(height: 20),
              _TodaySessionCard(
                verbs: data.plan.verbs,
                reviewCount: reviewCount,
                newCount: sessionNewCount,
                onStart: data.plan.verbs.isEmpty
                    ? null
                    : () => _startSession(
                          context,
                          data.store,
                          data.plan.verbs,
                        ),
              ),
              const SizedBox(height: 14),
              _VerbProgressCard(
                total: doushiBank.length,
                mastered: masteredCount,
                learning: learningCount,
                newCount: newCount,
              ),
              const SizedBox(height: 14),
              _ChooseVerbsCard(
                onTap: () => _openChooseMenu(context, data.store),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _startSession(
    BuildContext context,
    DoushiStudyStore store,
    List<Doushi> verbs,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DoushiExercise(
          selectedVerbs: List.of(verbs),
          verbShuffle: false,
          store: store,
        ),
      ),
    );
  }

  Future<void> _openChooseMenu(
    BuildContext context,
    DoushiStudyStore store,
  ) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DoushiChooseMenu(store: store),
      ),
    );
  }
}

class _DoushiMenuData {
  const _DoushiMenuData({
    required this.store,
    required this.plan,
  });

  final DoushiStudyStore store;
  final DoushiSessionPlan plan;
}

class _PageHeader extends StatelessWidget {
  const _PageHeader({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        IconButton(
          onPressed: onBack,
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          color: colorScheme.onSurface,
        ),
        const SizedBox(width: 8),
        Text(
          NA.t('verbs'),
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w900,
              ),
        ),
      ],
    );
  }
}

class _TodaySessionCard extends StatelessWidget {
  const _TodaySessionCard({
    required this.verbs,
    required this.reviewCount,
    required this.newCount,
    required this.onStart,
  });

  final List<Doushi> verbs;
  final int reviewCount;
  final int newCount;
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final previewVerbs = verbs.take(6).toList();
    final overflow = verbs.length - previewVerbs.length;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: colorScheme.onSecondary,
        borderRadius: BorderRadius.circular(28),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                NA.t('kanji_todays_session').toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${verbs.length} ${NA.t('doushi_verb_count')}',
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onPrimary,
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
                    color: colorScheme.secondary,
                  ),
                  _SessionCount(
                    label: NA.t('kanji_new'),
                    count: newCount,
                    color: colorScheme.onPrimary,
                  ),
                ],
              ),
              if (verbs.isNotEmpty) ...[
                const SizedBox(height: 16),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final verb in previewVerbs)
                      Container(
                        constraints: const BoxConstraints(minWidth: 34),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: colorScheme.onPrimary.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          verb.infinitive,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: colorScheme.onPrimary,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    if (overflow > 0)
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
                          '+$overflow',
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
        ),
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
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.circle, size: 9, color: color),
        const SizedBox(width: 5),
        Text(
          '$count $label',
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: colorScheme.onPrimary,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

class _VerbProgressCard extends StatelessWidget {
  const _VerbProgressCard({
    required this.total,
    required this.mastered,
    required this.learning,
    required this.newCount,
  });

  final int total;
  final int mastered;
  final int learning;
  final int newCount;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  NA.t('doushi_your_verbs'),
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  '$total ${NA.t('doushi_verb_count')}',
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Row(
                children: [
                  if (mastered > 0)
                    Expanded(
                      flex: mastered,
                      child: Container(height: 10, color: colorScheme.primary),
                    ),
                  if (learning > 0)
                    Expanded(
                      flex: learning,
                      child:
                          Container(height: 10, color: colorScheme.secondary),
                    ),
                  if (newCount > 0)
                    Expanded(
                      flex: newCount,
                      child: Container(
                        height: 10,
                        color: colorScheme.outlineVariant,
                      ),
                    ),
                  if (total == 0)
                    Expanded(
                      child: Container(
                        height: 10,
                        color: colorScheme.outlineVariant,
                      ),
                    ),
                ],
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
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: Theme.of(context).colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}

class _ChooseVerbsCard extends StatelessWidget {
  const _ChooseVerbsCard({required this.onTap});

  final VoidCallback onTap;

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
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            border: Border.all(color: colorScheme.outline),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colorScheme.secondaryContainer,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  Icons.tune,
                  color: colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      NA.t('doushi_choose_verbs'),
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurface,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      NA.t('doushi_choose_subtitle'),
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
