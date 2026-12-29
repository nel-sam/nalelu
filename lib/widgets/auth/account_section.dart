import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/auth/login_button.dart';
import 'package:nalelu/widgets/auth/pro_pages.dart';
import 'package:nrs_flutter_lib/widgets/n_account_section.dart';
import 'package:nrs_flutter_lib/widgets/n_account_section_labels.dart';

/// nalelu's account on the Settings page: the login button and, while
/// logged in, clearing the progress and deleting the account.
class AccountSection extends StatelessWidget {
  const AccountSection({super.key});

  @override
  Widget build(BuildContext context) {
    return NAccountSection(
      loginButton: const LoginButton(),
      proPages: proPages,
      labels: NAccountSectionLabels(
        clearProgress: NA.t('clear_progress'),
        clearProgressMessage: NA.t('clear_progress_message'),
        deleteAccount: NA.t('delete_account'),
        deleteAccountMessage: NA.t('delete_account_message'),
        deleteAccountFinalMessage: NA.t('delete_account_final_message'),
        cancel: NA.t('cancel'),
        failed: NA.t('account_action_failed'),
        getPro: NA.t('get_pro'),
        proActive: NA.t('pro_active'),
        loginBackupHint: NA.t('login_backup_hint'),
      ),
    );
  }
}
