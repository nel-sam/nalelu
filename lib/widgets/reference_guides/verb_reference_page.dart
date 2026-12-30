import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/doushi_exercise/verb_chart.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_search_page.dart';

/// Every verb in the order of its reading, with a search by kanji, reading or
/// meaning. Each opens its chart.
class VerbReferencePage extends StatelessWidget {
  const VerbReferencePage({super.key});

  @override
  Widget build(BuildContext context) {
    final verbs = [...doushiBank]
      ..sort((a, b) => _reading(a).compareTo(_reading(b)));
    return NReferenceSearchPage(
      header: NaPageHeader(title: NA.t('verbCharts')),
      searchHint: NA.t('doushi_search_verbs'),
      noResultsText: NA.t('doushi_no_search_results'),
      entries: [
        for (final verb in verbs)
          NReferenceEntry(
            title: verb.infinitive,
            label: [
              if (_reading(verb) != verb.infinitive) _reading(verb),
              verb.translation,
            ].join(' · '),
            searchTerms: [verb.infinitive, _reading(verb), verb.translation],
            page: (_) => VerbChart(doushi: verb),
          ),
      ],
    );
  }

  static String _reading(Doushi verb) => verb.casual.present.kanaWord;
}
