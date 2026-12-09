import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/native_number_chart.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/sino_number_chart.dart';
import 'package:nrs_flutter_lib/nrs_flutter_lib.dart';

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
    return Scaffold(
      appBar: Nrs.NrsAppBar(title: NA.t('numberChart'), context: context),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: _NumberSectionHeader(
              title: NA.t('nativeNumbers'),
              section: _NumberChartSection.native,
              expanded: _nativeExpanded,
              onPressed: () {
                setState(() => _nativeExpanded = !_nativeExpanded);
              },
            ),
          ),
          if (_nativeExpanded) const NativeNumberChart(),
          SliverToBoxAdapter(
            child: _NumberSectionHeader(
              title: NA.t('sinoNumbers'),
              section: _NumberChartSection.sino,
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
    );
  }
}

enum _NumberChartSection { native, sino }

class _NumberSectionHeader extends StatelessWidget {
  const _NumberSectionHeader({
    required this.title,
    required this.section,
    required this.expanded,
    required this.onPressed,
  });

  final String title;
  final _NumberChartSection section;
  final bool expanded;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final indicatorColor = switch (section) {
      _NumberChartSection.native => colorScheme.primary,
      _NumberChartSection.sino => colorScheme.inverseSurface,
    };

    return Semantics(
      button: true,
      expanded: expanded,
      label: title,
      onTap: onPressed,
      child: ExcludeSemantics(
        child: InkWell(
          onTap: onPressed,
          child: SizedBox(
            height: 52,
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Row(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    decoration: BoxDecoration(
                      color: indicatorColor,
                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: colorScheme.onSurface,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: SizedBox(
                      width: 36,
                      height: 36,
                      child: Icon(
                        expanded
                            ? Icons.keyboard_arrow_down
                            : Icons.keyboard_arrow_right,
                        color: colorScheme.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
