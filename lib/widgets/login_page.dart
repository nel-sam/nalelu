import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/auth/login_button.dart';
import 'package:nrs_flutter_lib/widgets/n_login_page.dart';

/// Asks the user to sign in, on first launch and while logged out.
class LoginPage extends StatelessWidget {
  final VoidCallback? onLogin;
  final VoidCallback? onSkip;

  const LoginPage({
    super.key,
    this.onLogin,
    this.onSkip,
  });

  @override
  Widget build(BuildContext context) {
    return NLoginPage(
      banner: SvgPicture.asset(
        'assets/banners/new_banner.svg',
        fit: BoxFit.cover,
      ),
      appName: 'nalelu',
      title: NA.t('login_banner_title'),
      details: NA.t('login_banner_details'),
      loginButton: LoginButton(onLogin: onLogin),
      skipLabel: NA.t('skip'),
      onSkip: onSkip,
    );
  }
}
