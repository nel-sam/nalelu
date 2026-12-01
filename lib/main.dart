import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:material_ui/material_ui.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:localization/localization.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/services/auth/auth_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/login_page.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nrs_flutter_lib/widgets/n_keyboard_message.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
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
  const NaleluApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ConfigNotifier()..load(),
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
            child: Column(
              children: [
                Expanded(child: child ?? const SizedBox.shrink()),
                const SafeArea(
                  top: false,
                  child: AdCard(),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _NaleluHomePageState extends State<NaleluHomePage> {
  Future<({bool isFirstTime, bool isLoggedIn})> _initialize() async {
    final isFirstTime = await getIsFirstTimeSetting();
    final isLoggedIn = await AuthService().verifyAuth();
    return (isFirstTime: isFirstTime, isLoggedIn: isLoggedIn);
  }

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
    final config = context.watch<ConfigNotifier>().state;
    if (!config.isLoaded) {
      return const NSpinner();
    }

    final enableAuth = config.config.enableAuth;

    if (_enteredMainMenu) {
      return MainMenu();
    }

    if (_showLoginBanner && enableAuth) {
      return LoginPage(
        onSkip: _openMainMenu,
      );
    }

    return FutureBuilder<({bool isFirstTime, bool isLoggedIn})>(
      future: _initialize(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const NSpinner();
          }

          final isFirstTime = snapshot.data!.isFirstTime;
          final isLoggedIn = snapshot.data!.isLoggedIn;

          if (isFirstTime) {
            return NKeyboardMessage(
              // TODO: these text items do not need to be params. Since we are using localization
              // they can be localized inside the widget itself.
              welcomeText: NA.t('welcome_to_nalelu'),
              detailsText: NA.t('japanese_keyboard_needed'),
              instructionsButtonText: NA.t('instructions'),
              continueLinkText: NA.t('continue'),
              imageUrl: 'assets/banners/slant_keyboard.png',
              onContinue: () async {
                await setFirstTimeSetting();
                if (!context.mounted) return;
                setState(() {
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
