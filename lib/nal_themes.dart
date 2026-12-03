import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/themes.dart';

const _vermilion = Color(0xFFD63A10);
const _orange = Color(0xFFF2602A);
const _brightOrange = Color(0xFFFF8A3D);
const _brownRed = Color(0xFF8A2A0A);
const _cream = Color(0xFFFFF5EB);
const _peach = Color(0xFFFFDCC2);
const _ink = Color(0xFF2A1710);
const _darkInk = Color(0xFF2A0D06);
const _mutedText = Color.fromRGBO(122, 90, 72, 1);
const _softBorder = Color(0xFFF2C9AA);
const _strongBorder = Color(0xFFD9A47F);
const _progressTrack = Color(0xFFF2D5BE);
const _success = Color(0xFF14804D);
const _successLight = Color(0xFFDDF5E8);
const _successDark = Color(0xFF0F6B40);

final naleluLightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: _cream,
  colorScheme: ColorScheme.light(
    primary: _vermilion,
    onPrimary: Colors.white,
    primaryContainer: _peach,
    onPrimaryContainer: _brownRed,
    secondary: _brightOrange,
    onSecondary: _darkInk,
    secondaryContainer: _peach,
    onSecondaryContainer: _brownRed,
    tertiary: _success,
    onTertiary: Colors.white,
    tertiaryContainer: _successLight,
    onTertiaryContainer: _successDark,
    surface: _cream,
    surfaceContainerLow: Colors.white,
    onSurface: _ink,
    onSurfaceVariant: _mutedText,
    outline: _strongBorder,
    outlineVariant: _softBorder,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeLight,
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) =>
          states.contains(WidgetState.selected) ? _vermilion : _softBorder,
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: _orange,
    linearTrackColor: _progressTrack,
  ),
);

final naleluDarkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: const Color.fromARGB(255, 20, 11, 8),
  colorScheme: ColorScheme.dark(
    primary: _vermilion,
    onPrimary: Colors.white,
    primaryContainer: _peach,
    onPrimaryContainer: _brownRed,
    secondary: _brightOrange,
    onSecondary: _darkInk,
    secondaryContainer: _peach,
    onSecondaryContainer: _brownRed,
    tertiary: _success,
    onTertiary: Colors.white,
    tertiaryContainer: _successLight,
    onTertiaryContainer: _successDark,
    surface: const Color.fromARGB(255, 20, 11, 8),
    surfaceContainerLow: _ink,
    onSurface: _cream,
    onSurfaceVariant: const Color.fromARGB(255, 145, 107, 85),
    outline: _strongBorder,
    outlineVariant: _softBorder,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeDark,
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? _brightOrange
          : Color(0xFF4A2A1C),
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: _brightOrange,
    linearTrackColor: Color(0xFF4A2A1C),
  ),
);
