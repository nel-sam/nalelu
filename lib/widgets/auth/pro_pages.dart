import 'package:nalelu/widgets/auth/pro_login_page.dart';
import 'package:nrs_flutter_lib/pro/n_pro_pages.dart';

/// nalelu's pages on the way to Pro for a logged-out user.
final proPages = NProPages(
  login: (onLogin, onSkip, onBuyFirst) => ProLoginPage(
    onLogin: onLogin,
    onSkip: onSkip,
    onBuyFirst: onBuyFirst,
  ),
  afterPurchase: (onLogin, onSkip) => ProLoginPage(
    onLogin: onLogin,
    onSkip: onSkip,
    purchased: true,
  ),
);
