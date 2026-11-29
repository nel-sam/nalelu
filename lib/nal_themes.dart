import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/themes.dart';

final primaryColor = Color(0xFFC84B25);
final _peachBg = Color.fromARGB(255, 247, 237, 224);
final _peachCard = Color.fromARGB(255, 247, 218, 184);
final _peachWatermark = Color(0xFFEAC29E);
final _goldBorder = Color(0xFFD5A657);
final _softBorder = Color(0xFFEBD3B7);

final naleluLightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: _peachBg,
  colorScheme: ColorScheme.light(
    primary: primaryColor,
    onPrimary: Colors.white,
    secondary: _peachCard,
    onSecondary: _peachWatermark,
    tertiary: _goldBorder,
    onTertiary: _softBorder,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeLight,
);

final naleluDarkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: _peachBg,
  colorScheme: ColorScheme.dark(
    primary: primaryColor,
    onPrimary: Colors.white,
    secondary: _peachCard,
    onSecondary: _peachWatermark,
    tertiary: _goldBorder,
    onTertiary: _softBorder,
  ),
  appBarTheme: nrsAppBarThemeDark,
  textTheme: nrsTextTheme,
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith((states) =>
        states.contains(WidgetState.selected) ? primaryColor : null),
    trackColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? primaryColor.withValues(alpha: 0.4)
          : null,
    ),
  ),
);
