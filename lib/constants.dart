import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/auth/n_auth_config.dart';
import 'package:nrs_flutter_lib/pro/n_pro_config.dart';
import 'package:nrs_flutter_lib/update/n_store_listing.dart';

const masteryThreshold = 3;

const ageExerciseCount = 10;
const mangeExerciseCount = 10;
const String appName = "nalelu";

const countExerciseCount = 20;
const jikanExerciseCount = 10;
const menuCardLabelFontSize = 27.0;
const menuCardLetterSpacing = -2.0;

class NAIcons {
  static IconData numbers = Icons.widgets_outlined;
  static IconData verbs = Icons.nordic_walking_outlined;
}

/// Uses Clerk's development instance instead of production, to go with a
/// local API (its appsettings.Development.json trusts that instance):
/// flutter run --dart-define=CLERK_DEV=true --dart-define=LANG_COACH_API_HOST=http://localhost:5030
const bool clerkDev = bool.fromEnvironment('CLERK_DEV');

/// nalelu's OAuth application in Clerk (public client, PKCE).
const naleluAuthConfig = clerkDev
    ? NAuthConfig(
        app: 'nalelu',
        clientId: 'MXZOtIZgZtMe2fIl',
        redirectUrl: 'nalelu://auth/',
        discoveryUrl:
            'https://usable-toucan-5530.clerk.accounts.dev/.well-known/openid-configuration',
      )
    : NAuthConfig(
        app: 'nalelu',
        clientId: 'iuRgIl9hOskUeSX5',
        redirectUrl: 'nalelu://auth/',
        discoveryUrl:
            'https://clerk.nelsonsamayoa.com/.well-known/openid-configuration',
      );

/// Sent to the API config, which returns this app's study tuning.
const String configAppId = 'nalelu';

// Override with: flutter run --dart-define=LANG_COACH_API_HOST=http://localhost:5030
const String langCoachApiHost = String.fromEnvironment(
  'LANG_COACH_API_HOST',
  defaultValue:
      'https://nrsdev-langapp-api-e9emahf0cefuaegm.westeurope-01.azurewebsites.net/',
);

/// RevenueCat's public SDK keys for this app (Project settings, API keys).
/// Empty until RevenueCat is set up: Pro then can't be bought here.
const naleluProConfig = NProConfig(
  appleApiKey: 'appl_JFopxLxQdadraKHtGjlHZNCPvja',
  googleApiKey: 'goog_pEhsodnhCmrgdfRmivcDMFdowuN',
);

/// Where the update page sends people.
const storeListing = NStoreListing(
  // TODO: add appStoreId, the number in nalelu's App Store link. Without it
  // the update page has no button on iOS.
  androidPackage: 'com.nrsdev.nalelu',
);
