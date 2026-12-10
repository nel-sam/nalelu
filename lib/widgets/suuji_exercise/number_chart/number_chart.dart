import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nalelu/widgets/shared/na_section_header.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/native_number_chart.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/sino_number_chart.dart';

class NumberChart extends StatefulWidget {
  const NumberChart({super.key});

  @override
  State<NumberChart> createState() => _NumberChartState();
}

class _NumberChartState extends State<NumberChart> {
  bool _nativeExpanded = true;
  bool _sinoExpanded = true;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
              child: NaPageHeader(title: NA.t('numberChart')),
            ),
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: NaSectionHeader(
                      title: NA.t('nativeNumbers'),
                      indicatorColor: colorScheme.primary,
                      expanded: _nativeExpanded,
                      onPressed: () {
                        setState(() => _nativeExpanded = !_nativeExpanded);
                      },
                    ),
                  ),
                  if (_nativeExpanded) const NativeNumberChart(),
                  SliverToBoxAdapter(
                    child: NaSectionHeader(
                      title: NA.t('sinoNumbers'),
                      indicatorColor: colorScheme.inverseSurface,
                      expanded: _sinoExpanded,
                      onPressed: () {
                        setState(() => _sinoExpanded = !_sinoExpanded);
                      },
                    ),
                  ),
                  if (_sinoExpanded)
                    if (_nativeExpanded)
                      const SliverToBoxAdapter(child: SinoNumberChart())
                    else
                      const SliverFillRemaining(
                        hasScrollBody: true,
                        child: SinoNumberChart(fillAvailableSpace: true),
                      ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
