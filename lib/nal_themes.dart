import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/themes.dart';

@immutable
class NaleluThemeColors extends ThemeExtension<NaleluThemeColors> {
  const NaleluThemeColors({
    required this.kanjiStar,
    required this.hintedCorrect,
    required this.onHintedCorrect,
  });

  final Color kanjiStar;
  final Color hintedCorrect;
  final Color onHintedCorrect;

  @override
  NaleluThemeColors copyWith({
    Color? kanjiStar,
    Color? hintedCorrect,
    Color? onHintedCorrect,
  }) =>
      NaleluThemeColors(
        kanjiStar: kanjiStar ?? this.kanjiStar,
        hintedCorrect: hintedCorrect ?? this.hintedCorrect,
        onHintedCorrect: onHintedCorrect ?? this.onHintedCorrect,
      );

  @override
  NaleluThemeColors lerp(covariant NaleluThemeColors? other, double t) {
    if (other == null) return this;
    return NaleluThemeColors(
      kanjiStar: Color.lerp(kanjiStar, other.kanjiStar, t)!,
      hintedCorrect: Color.lerp(hintedCorrect, other.hintedCorrect, t)!,
      onHintedCorrect: Color.lerp(onHintedCorrect, other.onHintedCorrect, t)!,
    );
  }
}

const _charcoal = Color.fromARGB(255, 20, 18, 17);
const _vermilion = Color(0xFFD63A10);
const _orange = Color(0xFFF2602A);
const _brightOrange = Color(0xFFFF8A3D);
const _kanjiStar = Color(0xFFFFC42F);
const _hintedCorrect = Color(0xFF996000);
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

// Light surface levels, warmer and darker than _cream as they go up.
const _creamContainer = Color(0xFFFDEBDC);
const _creamContainerHigh = Color(0xFFF9E1CE);
const _creamContainerHighest = Color(0xFFF5D7C0);

// Dark theme, sampled from the dark mock: warm neutral surfaces, an orange
// primary with dark text, and a brown hero card.
const _darkCharcoal = Color(0xFF0E0C0B);
const _darkContainerLow = Color(0xFF1D1B19);
const _darkContainer = Color(0xFF292622);
const _darkContainerHigh = Color(0xFF33302B);
const _darkContainerHighest = Color(0xFF393430);
const _darkOrange = Color(0xFFF0904F);
const _darkOnOrange = Color(0xFF260F08);
const _darkCream = Color(0xFFFAE3BD);
const _darkRust = Color(0xFF933419);
const _darkOnRust = Color(0xFFF9DDC5);
const _darkMutedText = Color(0xFFC9C2B9);
const _darkOutline = Color(0xFF6B635B);
const _darkHero = Color(0xFF361A12);
const _darkSuccess = Color(0xFF55A46F);
const _darkOnSuccess = Color(0xFF0B1F12);
const _darkSuccessContainer = Color(0xFF17291E);
const _darkOnSuccessContainer = Color(0xFFA2E1B9);
const _darkHintedCorrect = Color(0xFFF6CA5A);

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
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: Colors.white,
    surfaceContainer: _creamContainer,
    surfaceContainerHigh: _creamContainerHigh,
    surfaceContainerHighest: _creamContainerHighest,
    onSurface: _ink,
    onSurfaceVariant: _mutedText,
    outline: _strongBorder,
    outlineVariant: _softBorder,
    // The dark "hero" cards, in both themes.
    inverseSurface: _darkInk,
    onInverseSurface: Colors.white,
    inversePrimary: _brightOrange,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeLight,
  extensions: const [
    NaleluThemeColors(
      kanjiStar: _kanjiStar,
      hintedCorrect: _hintedCorrect,
      onHintedCorrect: Colors.white,
    ),
  ],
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
  scaffoldBackgroundColor: _charcoal,
  colorScheme: ColorScheme.dark(
    primary: _darkOrange,
    onPrimary: _darkOnOrange,
    primaryContainer: _darkContainer,
    onPrimaryContainer: _darkCream,
    secondary: _brightOrange,
    onSecondary: _darkInk,
    secondaryContainer: _darkRust,
    onSecondaryContainer: _darkOnRust,
    tertiary: _darkSuccess,
    onTertiary: _darkOnSuccess,
    tertiaryContainer: _darkSuccessContainer,
    onTertiaryContainer: _darkOnSuccessContainer,
    surface: _charcoal,
    surfaceContainerLowest: _darkCharcoal,
    surfaceContainerLow: _darkContainerLow,
    surfaceContainer: _darkContainer,
    surfaceContainerHigh: _darkContainerHigh,
    surfaceContainerHighest: _darkContainerHighest,
    onSurface: _cream,
    onSurfaceVariant: _darkMutedText,
    outline: _darkOutline,
    outlineVariant: _darkContainerHighest,
    // The hero cards.
    inverseSurface: _darkHero,
    onInverseSurface: _darkCream,
    inversePrimary: _darkOrange,
  ),
  textTheme: nrsTextTheme,
  appBarTheme: nrsAppBarThemeDark,
  extensions: const [
    NaleluThemeColors(
      kanjiStar: _kanjiStar,
      hintedCorrect: _darkHintedCorrect,
      onHintedCorrect: _darkOnOrange,
    ),
  ],
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStatePropertyAll(Colors.white),
    trackColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? _darkOrange
          : _darkContainerHighest,
    ),
  ),
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color: _darkOrange,
    linearTrackColor: _darkContainerHighest,
  ),
);
