import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/particles/particle_course.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/auth/pro_pages.dart';
import 'package:nalelu/widgets/coach/coach.dart';
import 'package:nalelu/widgets/menus/doushi_menu.dart';
import 'package:nalelu/widgets/menus/kanji_menu.dart';
import 'package:nalelu/widgets/menus/numbers_menu.dart';
import 'package:nalelu/widgets/menu/hero_menu_card.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/reference_guides/reference_guides_page.dart';
import 'package:nalelu/widgets/settings/settings_page.dart';
import 'package:nrs_flutter_lib/spotlight/n_spotlight_patterns_page.dart';
import 'package:nrs_flutter_lib/widgets/n_pro_banner.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_row_card.dart';
import 'package:nrs_flutter_lib/widgets/n_settings_button.dart';
import 'package:provider/provider.dart';

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  void _open(BuildContext context, Widget destination) {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => destination),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 18),
          child: Column(
            children: [
              const SizedBox(height: 8),
              const _MenuHeader(),
              const SizedBox(height: 14),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      NProBanner(
                        title: NA.t('pro_banner'),
                        benefits: [
                          NA.t('pro_benefit_kanji'),
                          NA.t('pro_benefit_coach'),
                          NA.t('pro_benefit_no_ads'),
                        ],
                        failed: NA.t('account_action_failed'),
                        proPages: proPages,
                      ),
                      HeroMenuCard(
                        transLabel: NA.t('coach'),
                        label: [FuriText(text: 'コーチ', furigana: 'こーち')],
                        svgAssetPath: 'assets/banners/new_banner.svg',
                        onTap: () => _open(context, Coach()),
                      ),
                      const SizedBox(height: 14),
                      NReferenceRowCard(
                        icon: Icons.menu_book_outlined,
                        title: NA.t('referenceGuides'),
                        onTap: () =>
                            _open(context, const ReferenceGuidesPage()),
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: SquareMenuCard(
                              transLabel: NA.t('numbersExercise'),
                              label: [FuriText(text: '数字', furigana: 'すうじ')],
                              watermarkChar: '数',
                              isBoldMode: false,
                              onTap: () => _open(context, NumbersMenu()),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: SquareMenuCard(
                              transLabel: NA.t('verbs'),
                              label: [FuriText(text: '動詞', furigana: 'どうし')],
                              watermarkChar: '動',
                              isBoldMode: true,
                              onTap: () => _open(
                                context,
                                const DoushiMenu(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Row(
                        children: [
                          Expanded(
                            child: WideMenuCard(
                              transLabel: NA.t('kanji'),
                              label: [FuriText(text: '漢字', furigana: 'かんじ')],
                              onTap: () => _open(context, KanjiMenu()),
                            ),
                          ),
                          const SizedBox(width: 14),
                          Expanded(
                            child: WideMenuCard(
                              transLabel: NA.t('spotlight_menu'),
                              label: [FuriText(text: '助詞', furigana: 'じょし')],
                              onTap: () => _open(
                                context,
                                const NSpotlightPatternsPage(
                                    course: particleCourse),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 14),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 6),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuHeader extends StatelessWidget {
  const _MenuHeader();

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final config = context.watch<ConfigNotifier>().state.config;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                appName,
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w900,
                  height: 1.0,
                  letterSpacing: -1.0,
                  color: colorScheme.onSurface,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '日本語を学ぼう',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: colorScheme.primary,
                ),
              ),
            ],
          ),
        ),
        // Settings only holds the account for now.
        if (config.enableAuth)
          NSettingsButton(
            tooltip: NA.t('settings'),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const SettingsPage()),
            ),
          ),
      ],
    );
  }
}
