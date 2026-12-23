import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nrs_flutter_lib/widgets/n_login_button.dart';
import 'package:provider/provider.dart';

/// nalelu's login button: loads the config again for the user who logged in
/// or out, since it depends on who that is (premium levels).
class LoginButton extends StatelessWidget {
  const LoginButton({super.key, this.onLogin});

  final VoidCallback? onLogin;

  @override
  Widget build(BuildContext context) {
    final config = context.read<ConfigNotifier>();
    return NLoginButton(
      loginLabel: NA.t('login'),
      logoutLabel: NA.t('logout'),
      loginFailedMessage: NA.t('login_failed'),
      onLogin: () async {
        await config.load();
        onLogin?.call();
      },
      onLogout: config.load,
    );
  }
}
