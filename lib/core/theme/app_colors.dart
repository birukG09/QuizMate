import 'package:material_ui/material_ui.dart';

/// QuizMate's color palettes and the light and dark schemes built from them.
///
/// Widgets should read colors from `Theme.of(context).colorScheme`, never from
/// this class, so that they follow the active theme.
abstract final class AppColors {
  // Primary palette: brand green. Main buttons, progress and selection.
  static const Color primary40 = Color(0xFF1F9D54);
  static const Color primary60 = Color(0xFF3DBE75);
  static const Color primary95 = Color(0xFFE6F6EC);

  // Secondary palette: deep green. Links, outlined buttons and icons.
  static const Color secondary10 = Color(0xFF0A2E1A);
  static const Color secondary20 = Color(0xFF173A27);
  static const Color secondary30 = Color(0xFF15663D);
  static const Color secondary80 = Color(0xFF8ADBAC);
  static const Color secondary90 = Color(0xFFA6E8C1);

  // Text colors.
  static const Color ink = Color(0xFF14211A);
  static const Color inkInverse = Color(0xFFE6EDE9);

  static const ColorScheme light = ColorScheme(
    brightness: Brightness.light,
    primary: primary40,
    onPrimary: Color(0xFFFFFFFF),
    primaryContainer: primary95,
    onPrimaryContainer: secondary30,
    secondary: secondary30,
    onSecondary: Color(0xFFFFFFFF),
    secondaryContainer: primary95,
    onSecondaryContainer: secondary30,
    error: Color(0xFFB23A3F),
    onError: Color(0xFFFFFFFF),
    errorContainer: Color(0xFFFEF4F3),
    onErrorContainer: ink,
    surface: Color(0xFFFFFFFF),
    onSurface: ink,
    onSurfaceVariant: Color(0xFF5F6862),
    surfaceDim: Color(0xFFE2E7E4),
    surfaceBright: Color(0xFFFFFFFF),
    surfaceContainerLowest: Color(0xFFFFFFFF),
    surfaceContainerLow: Color(0xFFFAFCFB),
    surfaceContainer: Color(0xFFF4F6F5),
    surfaceContainerHigh: Color(0xFFECF0EE),
    surfaceContainerHighest: Color(0xFFE2E7E4),
    outline: Color(0xFF7E8882),
    outlineVariant: Color(0xFFDCE2DE),
    inverseSurface: ink,
    onInverseSurface: Color(0xFFFFFFFF),
    inversePrimary: primary60,
  );

  static const ColorScheme dark = ColorScheme(
    brightness: Brightness.dark,
    primary: primary60,
    onPrimary: Color(0xFF06210F),
    primaryContainer: secondary20,
    onPrimaryContainer: secondary90,
    secondary: secondary80,
    onSecondary: secondary10,
    secondaryContainer: secondary20,
    onSecondaryContainer: secondary90,
    error: Color(0xFFF2A3A5),
    onError: Color(0xFF4A1013),
    errorContainer: Color(0xFF3B1D1F),
    onErrorContainer: inkInverse,
    surface: Color(0xFF0F1713),
    onSurface: inkInverse,
    onSurfaceVariant: Color(0xFFA9B5AE),
    surfaceDim: Color(0xFF0F1713),
    surfaceBright: Color(0xFF344039),
    surfaceContainerLowest: Color(0xFF0A110D),
    surfaceContainerLow: Color(0xFF151E19),
    surfaceContainer: Color(0xFF1A241F),
    surfaceContainerHigh: Color(0xFF232E28),
    surfaceContainerHighest: Color(0xFF2E3A33),
    outline: Color(0xFF7F8C85),
    outlineVariant: Color(0xFF2E3A33),
    inverseSurface: inkInverse,
    onInverseSurface: ink,
    inversePrimary: primary40,
  );
}
