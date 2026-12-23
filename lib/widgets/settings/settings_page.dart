import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/auth/account_section.dart';
import 'package:nalelu/widgets/settings/settings_section_label.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';

/// The app's settings. For now only the account.
class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 20, 8),
              child: NaPageHeader(title: NA.t('settings')),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                children: [
                  SettingsSectionLabel(NA.t('account')),
                  const AccountSection(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
