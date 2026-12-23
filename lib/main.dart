import 'dart:async';

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:localization/localization.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/guidance_flags.dart';
import 'package:nalelu/services/auth/token_storage.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/auth/auth_notifier.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/keyboard_message_page.dart';
import 'package:nalelu/widgets/login_page.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nalelu/widgets/shared/keyboard_inset_above_footer.dart';
import 'package:nalelu/widgets/shared/max_width_content.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Before runApp: the config load and the login state both read tokens.
  try {
    await TokenStorage().clearIfReinstalled();
  } catch (error) {
    // Never block the app from starting; the old session stays at worst.
    debugPrint('Install check failed: ${error.runtimeType}');
  }
  // One-time guidance counts as seen until this loads, a moment after launch.
  unawaited(GuidanceFlags.load());
  MobileAds.instance.initialize();

  final RequestConfiguration requestConfiguration = RequestConfiguration(
      ageRestrictedTreatment: AgeRestrictedTreatment.unspecified);
  MobileAds.instance.updateRequestConfiguration(requestConfiguration);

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

  /// Defaults to the real Entra sign-in.
  final AuthNotifier? authNotifier;

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ConfigNotifier(configService: configService)..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => (authNotifier ?? AuthNotifier())..load(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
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
          return ColoredBox(
            color: Theme.of(context).scaffoldBackgroundColor,
            child: MaxWidthContent(
              child: Column(
                children: [
                  Expanded(
                    child: KeyboardInsetAboveFooter(
                      child: child ?? const SizedBox.shrink(),
                    ),
                  ),
                  if (showAds)
                    const SafeArea(
                      top: false,
                      child: AdCard(),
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

  bool _showLoginBanner = false;
  bool _enteredMainMenu = false;

  void _openMainMenu() {
    setState(() {
      _showLoginBanner = false;
      _enteredMainMenu = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final isConfigLoaded =
        context.select<ConfigNotifier, bool>((config) => config.state.isLoaded);
    final isAuthLoaded =
        context.select<AuthNotifier, bool>((auth) => auth.isLoaded);
    final isLoggedIn =
        context.select<AuthNotifier, bool>((auth) => auth.isLoggedIn);
    final enableAuth = context.select<ConfigNotifier, bool>(
        (config) => config.state.config.enableAuth);
    if (!isConfigLoaded || !isAuthLoaded) {
      return const NSpinner();
    }

    if (_enteredMainMenu) {
      return MainMenu();
    }

    // Logged in already (or just now, from this page): straight to the menu.
    if (_showLoginBanner && enableAuth && !isLoggedIn) {
      return LoginPage(
        onSkip: _openMainMenu,
        onLogin: _openMainMenu,
      );
    }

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
                  _showLoginBanner = true;
                });
              },
            );
          } else if (!isLoggedIn && enableAuth) {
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
