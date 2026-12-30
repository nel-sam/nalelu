import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/main.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/widgets/menu/hero_menu_card.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nrs_flutter_lib/pro/n_pro_notifier.dart';
import 'package:nrs_flutter_lib/widgets/n_pro_banner.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _LocalConfigService extends ConfigService {
  @override
  Future<Config> getConfig() async => const Config(enableAuth: false);
}

/// Opens the main menu on a screen of [size] logical pixels.
Future<void> _openMenu(WidgetTester tester, Size size,
    {double keyboard = 0}) async {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = size * 2;
  tester.view.viewInsets = FakeViewPadding(bottom: keyboard * 2);
  addTearDown(tester.view.reset);
  // No one is logged in.
  const storage = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  final messenger = tester.binding.defaultBinaryMessenger;
  messenger.setMockMethodCallHandler(storage, (_) async => null);
  addTearDown(() => messenger.setMockMethodCallHandler(storage, null));
  // The app's translations load from assets, which needs real time.
  await tester.runAsync(() async {
    await tester.pumpWidget(
        NaleluApp(showAds: false, configService: _LocalConfigService()));
    await Future<void>.delayed(const Duration(milliseconds: 300));
  });
  await tester.pumpAndSettle();
}

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({'isFirstTime': false}));

  // Most users don't have Pro, so the menu has its banner.
  setUp(() => NProNotifier.instance = NProNotifier(config: naleluProConfig));
  tearDown(() => NProNotifier.instance = null);

  // iPad Pro 13", iPad Pro 11" and iPad mini.
  for (final size in const [
    Size(1032, 1376),
    Size(834, 1194),
    Size(744, 1133)
  ]) {
    testWidgets('the menu is magnified and fits on a $size tablet',
        (tester) async {
      await _openMenu(tester, size);

      expect(tester.takeException(), isNull);
      expect(tester.getSize(find.byType(MainMenu)).width, closeTo(688, 0.1));
      expect(tester.getSize(find.byType(NProBanner)).height, greaterThan(0));
      final menu = tester.getRect(find.byType(MainMenu));
      expect(menu.left, closeTo(0, 0.1));
      expect(menu.width, closeTo(size.width, 0.1));
      expect(tester.getRect(find.byType(HeroMenuCard)).height,
          lessThan(size.height * 0.4));
      expect(tester.getRect(find.byType(WideMenuCard).last).bottom,
          lessThan(size.height));
    });
  }

  testWidgets('phones keep their size', (tester) async {
    await _openMenu(tester, const Size(402, 874));

    expect(tester.takeException(), isNull);
    expect(tester.getSize(find.byType(MainMenu)), const Size(402, 874));
  });

  testWidgets('the keyboard covers the same part of a magnified screen',
      (tester) async {
    await _openMenu(tester, const Size(1032, 1376), keyboard: 420);

    final insets =
        MediaQuery.viewInsetsOf(tester.element(find.byType(MainMenu)));
    expect(insets.bottom, closeTo(420 / 1.5, 0.1));
  });
}
