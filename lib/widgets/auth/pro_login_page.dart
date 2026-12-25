import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/auth/login_button.dart';
import 'package:nrs_flutter_lib/widgets/n_pro_login_page.dart';

/// Asks a logged-out user to sign in on the way to Pro, and says why: Pro
/// belongs to the account. They can also buy first; then, [purchased], the
/// page asks them to make an account to keep Pro.
class ProLoginPage extends StatelessWidget {
  const ProLoginPage({
    super.key,
    this.onLogin,
    this.onSkip,
    this.onBuyFirst,
    this.purchased = false,
  });

  final VoidCallback? onLogin;
  final VoidCallback? onSkip;
  final VoidCallback? onBuyFirst;

  /// Shown after buying Pro without an account.
  final bool purchased;

  @override
  Widget build(BuildContext context) {
    return NProLoginPage(
      banner: SvgPicture.asset(
        'assets/banners/new_banner.svg',
        fit: BoxFit.cover,
      ),
      appName: 'nalelu',
      title: NA.t(purchased ? 'pro_account_title' : 'pro_login_title'),
      details: NA.t(purchased ? 'pro_account_details' : 'pro_login_details'),
      benefits: [
        if (!purchased) ...[
          NA.t('pro_benefit_kanji'),
          NA.t('pro_benefit_coach'),
          NA.t('pro_benefit_backup'),
          NA.t('pro_benefit_no_ads'),
        ],
      ],
      otherLabel: purchased ? null : NA.t('pro_buy_first'),
      onOther: onBuyFirst,
      loginButton: LoginButton(onLogin: onLogin),
      skipLabel: NA.t('not_now'),
      onSkip: onSkip,
    );
  }
}
