import 'dart:math';

import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';

enum DoushiVerbType { regular, irregular }

enum DoushiStatusFilter { all, review, newVerbs, mastered }

class DoushiSessionFilters {
  DoushiSessionFilters({
    required Set<DoushiVerbType> types,
    required Set<VerbEndingType> endings,
    this.status = DoushiStatusFilter.all,
  })  : types = Set.unmodifiable(types),
        endings = Set.unmodifiable(endings);

  factory DoushiSessionFilters.all() => DoushiSessionFilters(
        types: DoushiVerbType.values.toSet(),
        endings: const {},
      );

  factory DoushiSessionFilters.chooseDefaults() => DoushiSessionFilters(
        types: {DoushiVerbType.regular},
        endings: {
          VerbEndingType.ku,
          VerbEndingType.gu,
          VerbEndingType.bu,
          VerbEndingType.mu,
        },
      );

  final Set<DoushiVerbType> types;
  final Set<VerbEndingType> endings;
  final DoushiStatusFilter status;

  DoushiSessionFilters copyWith({
    Set<DoushiVerbType>? types,
    Set<VerbEndingType>? endings,
    DoushiStatusFilter? status,
  }) =>
      DoushiSessionFilters(
        types: types ?? this.types,
        endings: endings ?? this.endings,
        status: status ?? this.status,
      );
}

class DoushiSessionPlan {
  const DoushiSessionPlan({
    required this.matchingCount,
    required this.verbs,
  });

  final int matchingCount;
  final List<Doushi> verbs;
}

class DoushiSessionBuilder {
  DoushiSessionBuilder({List<Doushi>? bank}) : bank = bank ?? doushiBank;

  final List<Doushi> bank;

  DoushiSessionPlan createPlan(
    DoushiStudyStore store, {
    DoushiSessionFilters? filters,
    Random? random,
  }) {
    final activeFilters = filters ?? DoushiSessionFilters.all();
    final matchingVerbs =
        bank.where((verb) => _matches(verb, store, activeFilters)).toList();
    final session = List<Doushi>.of(matchingVerbs)..shuffle(random ?? Random());
    return DoushiSessionPlan(
      matchingCount: matchingVerbs.length,
      verbs: List.unmodifiable(session),
    );
  }

  bool _matches(
    Doushi verb,
    DoushiStudyStore store,
    DoushiSessionFilters filters,
  ) {
    final type =
        verb.isIrregular ? DoushiVerbType.irregular : DoushiVerbType.regular;
    if (!filters.types.contains(type)) return false;
    if (filters.endings.isNotEmpty &&
        !filters.endings.contains(verb.verbEndingType)) {
      return false;
    }

    final status = store.statusFor(verb.infinitive);
    return switch (filters.status) {
      DoushiStatusFilter.all => true,
      DoushiStatusFilter.review => status == DoushiProgressStatus.learning,
      DoushiStatusFilter.newVerbs => status == DoushiProgressStatus.newVerb,
      DoushiStatusFilter.mastered => status == DoushiProgressStatus.mastered,
    };
  }
}
