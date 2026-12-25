import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/auth/pro_pages.dart';
import 'package:nrs_flutter_lib/pro/n_open_pro.dart';
import 'package:nrs_flutter_lib/pro/n_paywall_result.dart';

/// Opens the Pro paywall from a locked feature; a logged-out user first sees
/// the Pro login page, which says why Pro needs an account.
Future<NPaywallResult> showPro(BuildContext context) =>
    openPro(context, pages: proPages);
