import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/themes.dart';

const vermilion = Color(0xFFD63A10);
const orange = Color(0xFFF2602A);
const brightOrange = Color(0xFFFF8A3D);
const brownRed = Color(0xFF8A2A0A);
const cream = Color(0xFFFFF5EB);
const peach = Color(0xFFFFDCC2);
const ink = Color(0xFF2A1710);
const darkInk = Color(0xFF2A0D06);
const mutedText = Color(0xFF7A5A48);
const softBorder = Color(0xFFF2C9AA);
const strongBorder = Color(0xFFD9A47F);
const progressTrack = Color(0xFFF2D5BE);
const success = Color(0xFF14804D);
const successLight = Color(0xFFDDF5E8);
const successDark = Color(0xFF0F6B40);

final naleluLightTheme = ThemeData(
  brightness: Brightness.light,
  scaffoldBackgroundColor: cream,
  colorScheme: ColorScheme.light(
    primary: vermilion,
    onPrimary: Colors.white,
    primaryContainer: peach,
    onPrimaryContainer: brownRed,
    secondary: brightOrange,
    onSecondary: darkInk,
    secondaryContainer: peach,
    onSecondaryContainer: brownRed,
    tertiary: success,
    onTertiary: Colors.white,
    tertiaryContainer: successLight,
    onTertiaryContainer: successDark,
    surface: cream,
    onSurface: ink,
    onSurfaceVariant: mutedText,
    outline: strongBorder,
    outlineVariant: softBorder,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeLight,
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) =>
          states.contains(WidgetState.selected) ? vermilion : softBorder,
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: orange,
    linearTrackColor: progressTrack,
  ),
);

final naleluDarkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Color(0xFF1A0B06),
  colorScheme: ColorScheme.dark(
    primary: brightOrange,
    onPrimary: darkInk,
    primaryContainer: Color(0xFFA02A07),
    onPrimaryContainer: peach,
    secondary: Color(0xFFFFB48A),
    onSecondary: darkInk,
    tertiary: Color(0xFF4CC38A),
    surface: Color(0xFF1A0B06),
    onSurface: cream,
    onSurfaceVariant: Color(0xFFE3C9B2),
    outline: Color(0xFF9A6A50),
    outlineVariant: Color(0xFF4A2A1C),
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeDark,
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? brightOrange
          : Color(0xFF4A2A1C),
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: brightOrange,
    linearTrackColor: Color(0xFF4A2A1C),
  ),
);
