import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart' show ListTile;
import 'package:nalelu/lang_data/particles/particle_course.dart';
import 'package:nalelu/main.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/services/lang_coach_service.dart';
import 'package:nalelu/widgets/coach/coach.dart';
import 'package:nrs_flutter_lib/spotlight/n_spotlight_patterns_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/app.dart';
import 'support/local_config_service.dart';
import 'support/store_screenshots.dart';

const _feedback = '''
Great work on the counters! Focus on these next:

1. The object particle を
It marks what the action is done to.
(本:ほん)を(読:よ)む。

2. The te-form of (行:い)く
It is an exception: (行:い)って.
(駅:えき)に(行:い)ってください。''';

/// Feedback like the API's, without calling it.
final _coachApi = MockClient(
  (_) async => http.Response.bytes(
    utf8.encode(jsonEncode({'feedback': _feedback})),
    200,
  ),
);

Map<String, dynamic>? _question;

/// The same question every time, so the level check has seven of them.
Future<Coach> _coach() async {
  final bank =
      jsonDecode(await rootBundle.loadString(Coach.questionAsset)) as List;
  final question = _question = bank
      .cast<Map<String, dynamic>>()
      .firstWhere((question) => question['id'] == 'q004');
  return Coach(
    questionJsonStr: jsonEncode(List.filled(7, question)),
    service: LangCoachService(client: _coachApi),
  );
}

/// The images for the App Store and Google Play. Run it with
/// store_screenshots.sh in the langapps folder. Every new feature gets a
/// screen here, with a new name.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  setUp(() async {
    final preferences = await SharedPreferences.getInstance();
    await preferences.clear();
    await preferences.setBool('isFirstTime', false);
  });

  void screenshot(
    String name,
    Future<void> Function(WidgetTester tester) show,
  ) =>
      storeScreenshot(
        name,
        app: () => NaleluApp(
            showAds: false,
            configService: LocalConfigService(const Config(enableAuth: false))),
        show: show,
      );

  int right() => _question?['correct-answer-index'] as int;

  screenshot('main_menu', (tester) async {});

  screenshot('coach_question', (tester) async {
    await openPage(tester, await _coach());
    await tapAndSettle(tester, find.text('Next'));
    await tapAndSettle(tester, find.byType(ListTile).at(right()));
  });

  screenshot('coach_feedback', (tester) async {
    await openPage(tester, await _coach());
    await tapAndSettle(tester, find.text('Next'));
    await finishCoach(tester, right: right(), next: 'Next');
    await pumpUntilFound(tester, find.text('Your coach says'));
    expect(find.text('OUT OF 7'), findsOneWidget);
  });

  screenshot('particles_path', (tester) async {
    await openPage(tester, NSpotlightPatternsPage(course: particleCourse));
    await pumpUntilFound(tester, find.text('Start'));
  });

  screenshot('particles_lesson', (tester) async {
    await openPage(tester, NSpotlightPatternsPage(course: particleCourse));
    await pumpUntilFound(tester, find.text('Start'));
    await tapAndSettle(tester, find.text('Start'));
  });
}
