import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:localization/localization.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:nalelu/state/suuji/number_results.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/guidance_flags.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/keyboard_message_page.dart';
import 'package:nalelu/widgets/login_page.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nalelu/widgets/shared/keyboard_inset_above_footer.dart';
import 'package:nalelu/widgets/shared/max_width_content.dart';
import 'package:nalelu/widgets/shared/tablet_scale.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:nrs_flutter_lib/auth/n_auth_service.dart';
import 'package:nrs_flutter_lib/auth/n_token_storage.dart';
import 'package:nrs_flutter_lib/pro/n_pro_notifier.dart';
import 'package:nrs_flutter_lib/pro/n_unless_pro.dart';
import 'package:nrs_flutter_lib/spotlight/state/n_spotlight_store.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync_observer.dart';
import 'package:nrs_flutter_lib/update/n_app_version.dart';
import 'package:nrs_flutter_lib/update/n_update_gate.dart';
import 'package:nrs_flutter_lib/update/n_update_labels.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  NAuthService.config = naleluAuthConfig;
  NApiClient.defaultBaseUrl = langCoachApiHost;
  NStudySync.instance = NStudySync(app: 'nalelu', books: [
    KanjiStudyStore.book,
    DoushiStudyStore.book,
    CountStudyStore.log,
    NSpotlightStore.log,
    timeResults,
    ageResults,
  ]);
  NProNotifier.instance = NProNotifier(config: naleluProConfig);
  unawaited(NProNotifier.instance?.start());
  // Before runApp: the config load and the login state both read tokens.
  try {
    await NTokenStorage().clearIfReinstalled();
  } catch (error) {
    // Never block the app from starting; the old session stays at worst.
    debugPrint('Install check failed: ${error.runtimeType}');
  }
  // Before runApp: the first API call sends the version.
  await NAppVersion.load();
  // One-time guidance counts as seen until this loads, a moment after launch.
  unawaited(GuidanceFlags.load());
  // Configure before initialize: initialize holds the Ads lock on another
  // thread while it waits for WebView to start on the main thread. A
  // configure call after it waited for that lock on the main thread, a
  // deadlock that kept the app on the splash screen (mostly after a data wipe).
  final RequestConfiguration requestConfiguration = RequestConfiguration(
      ageRestrictedTreatment: AgeRestrictedTreatment.unspecified);
  MobileAds.instance.updateRequestConfiguration(requestConfiguration);
  MobileAds.instance.initialize();

  runApp(NaleluApp());
}

Future<bool> getIsFirstTimeSetting() async {
  final preferences = (await SharedPreferences.getInstance());
  final isFirstTime = preferences.getBool('isFirstTime') ?? true;
  return isFirstTime;
}

Future setFirstTimeSetting() async {
  final preferences = (await SharedPreferences.getInstance());
  preferences.setBool("isFirstTime", false);
}

class NaleluHomePage extends StatefulWidget {
  const NaleluHomePage({super.key});

  @override
  _NaleluHomePageState createState() => _NaleluHomePageState();
}

class NaleluApp extends StatelessWidget {
  const NaleluApp({
    super.key,
    this.showAds = true,
    this.configService,
    this.authNotifier,
  });

  /// Integration tests turn ads off so they never request real ads.
  final bool showAds;

  /// Defaults to the remote config service.
  final ConfigService? configService;

  /// Defaults to the real Clerk sign-in.
  final NAuthNotifier? authNotifier;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ConfigNotifier(configService: configService)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) {
            final auth = authNotifier ?? NAuthNotifier();
            NStudySync.instance?.attach(auth);
            NProNotifier.instance?.attach(auth);
            return auth..load();
          },
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorObservers: [NStudySyncObserver()],
        title: appName,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: [
          const Locale('en', 'US'),
          const Locale('es', 'MX'),
        ],
        themeMode: ThemeMode.system,
        theme: naleluLightTheme,
        darkTheme: naleluDarkTheme,
        home: NaleluHomePage(),
        builder: (context, child) {
          return NUpdateGate(
            minSupportedVersion: context.select<ConfigNotifier, String?>(
              (config) => config.state.config.minSupportedVersion,
            ),
            listing: storeListing,
            labels: NUpdateLabels(
              title: NA.t('update_title'),
              details: NA.t('update_details'),
              button: NA.t('update_button'),
            ),
            onReturn: () => context.read<ConfigNotifier>().refresh(),
            child: ColoredBox(
              color: Theme.of(context).scaffoldBackgroundColor,
              child: Column(
                children: [
                  Expanded(
                    child: KeyboardInsetAboveFooter(
                      child: TabletScale(
                        child: MaxWidthContent(
                          child: child ?? const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                  if (showAds)
                    // Pro removes the ads.
                    const NUnlessPro(
                      child: SafeArea(top: false, child: AdCard()),
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _NaleluHomePageState extends State<NaleluHomePage> {
  // Read once: build runs again whenever the config or login changes.
  Future<bool> _isFirstTime = getIsFirstTimeSetting();

  // Decided once, when the config and login state have loaded: logging out
  // later in Settings keeps the menu.
  bool? _askLogin;

  void _openMainMenu() => setState(() => _askLogin = false);

  @override
  Widget build(BuildContext context) {
    final isConfigLoaded =
        context.select<ConfigNotifier, bool>((config) => config.state.isLoaded);
    final isAuthLoaded =
        context.select<NAuthNotifier, bool>((auth) => auth.isLoaded);
    final enableAuth = context.select<ConfigNotifier, bool>(
        (config) => config.state.config.enableAuth);
    if (!isConfigLoaded || !isAuthLoaded) {
      return const NSpinner();
    }
    final askLogin =
        _askLogin ??= enableAuth && !context.read<NAuthNotifier>().isLoggedIn;

    return FutureBuilder<bool>(
      future: _isFirstTime,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const NSpinner();
          }

          final isFirstTime = snapshot.data ?? true;

          if (isFirstTime) {
            return KeyboardMessage(
              detailsText: NA.t('japanese_keyboard_needed'),
              instructionsButtonText: NA.t('instructions'),
              continueLinkText: NA.t('continue'),
              onContinue: () async {
                await setFirstTimeSetting();
                if (!context.mounted) return;
                setState(() {
                  _isFirstTime = Future.value(false);
                });
              },
            );
          } else if (askLogin) {
            return LoginPage(onSkip: _openMainMenu, onLogin: _openMainMenu);
          } else {
            return MainMenu();
          }
        } else {
          return NSpinner();
        }
      },
    );
  }
}
