import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/login_page.dart';
import 'package:nrs_flutter_lib/pro/n_open_pro.dart';
import 'package:nrs_flutter_lib/pro/n_paywall_result.dart';

/// Opens the Pro paywall from a locked feature; a logged-out user logs in
/// on the login page first.
Future<NPaywallResult> showPro(BuildContext context) => openPro(
      context,
      loginPage: (onLogin, onSkip) =>
          LoginPage(onLogin: onLogin, onSkip: onSkip),
    );
