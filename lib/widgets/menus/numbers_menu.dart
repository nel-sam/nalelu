import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/settings_screen.dart';

class NumbersMenu extends StatelessWidget {
  const NumbersMenu({super.key});

  void _openSettings(BuildContext context, ExerciseType exerciseType) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SettingsScreen(exerciseType: exerciseType),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final cardWidth = (constraints.maxWidth - 12) / 2;
              final cardHeight =
                  (cardWidth * 0.89).clamp(0.0, 200.0).toDouble();

              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 8),
                    Material(
                      color: colorScheme.onPrimary,
                      elevation: 2,
                      shadowColor: colorScheme.shadow,
                      shape: const CircleBorder(),
                      child: IconButton(
                        constraints: const BoxConstraints.tightFor(
                          width: 48,
                          height: 48,
                        ),
                        padding: EdgeInsets.zero,
                        onPressed: () => Navigator.of(context).maybePop(),
                        tooltip:
                            MaterialLocalizations.of(context).backButtonTooltip,
                        icon: const Icon(Icons.arrow_back),
                        color: colorScheme.onSurface,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      NA.t('numbers'),
                      style: TextStyle(
                        color: colorScheme.onSurface,
                        fontSize: 34,
                        fontWeight: FontWeight.w900,
                        height: 1,
                        letterSpacing: -1,
                      ),
                    ),
                    FuriganaText(
                      furiTexts: [
                        FuriText(
                          text: '数字',
                          furigana: 'すうじ',
                          boldText: true,
                        ),
                      ],
                      fontSize: 20,
                      textColor: colorScheme.primary,
                    ),
                    const SizedBox(height: 22),
                    Row(
                      children: [
                        Expanded(
                          child: SquareMenuCard(
                            transLabel: NA.t('time'),
                            label: [
                              FuriText(text: '時間', furigana: 'じかん'),
                            ],
                            watermarkChar: '時',
                            height: cardHeight,
                            onTap: () =>
                                _openSettings(context, ExerciseType.jikan),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: SquareMenuCard(
                            transLabel: NA.t('age'),
                            label: [
                              FuriText(text: '年齢', furigana: 'ねんれい'),
                            ],
                            watermarkChar: '年',
                            isBoldMode: true,
                            height: cardHeight,
                            onTap: () =>
                                _openSettings(context, ExerciseType.age),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    WideMenuCard(
                      transLabel: NA.t('counting'),
                      label: [
                        FuriText(text: '数', furigana: 'かぞ'),
                        FuriText(text: 'えること'),
                      ],
                      onTap: () => _openSettings(context, ExerciseType.count),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
