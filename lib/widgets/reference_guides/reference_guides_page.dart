import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/reference_guides/verb_reference_page.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_row_card.dart';

/// Every guide and chart in one place, to look something up without starting
/// an exercise.
class ReferenceGuidesPage extends StatelessWidget {
  const ReferenceGuidesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final rows = [
      NReferenceRowCard(
        icon: Icons.swap_horiz,
        title: NA.t('verbCharts'),
        label: '動詞 · どうし',
        onTap: () => _open(context, const VerbReferencePage()),
      ),
      NReferenceRowCard(
        icon: Icons.pin_outlined,
        title: NA.t('numberChart'),
        label: '数字 · すうじ',
        onTap: () => _open(context, const NumberChart()),
      ),
    ];
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NaPageHeader(title: NA.t('referenceGuides')),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                itemCount: rows.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (_, index) => rows[index],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _open(BuildContext context, Widget page) =>
      Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));
}
