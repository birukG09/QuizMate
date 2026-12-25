import 'package:material_ui/material_ui.dart';

/// QuizMate's text styles, set in Manrope.
///
/// Widgets should read these from `Theme.of(context).textTheme`:
///
/// * display: scores and other big numbers
/// * headline: screen titles (large), greetings (medium), questions (small)
/// * title: card headlines (large), section headings (medium), list items and
///   field labels (small)
/// * body: answers (large), general text (medium), captions (small)
/// * label: buttons (large), tags (medium), navigation (small)
abstract final class AppTypography {
  static const String fontFamily = 'Manrope';

  static const double appBarTitleSize = 17;

  static const TextTheme textTheme = TextTheme(
    displayLarge: TextStyle(
      fontSize: 40,
      height: 1.2,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    displayMedium: TextStyle(
      fontSize: 34,
      height: 1.2,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    displaySmall: TextStyle(
      fontSize: 28,
      height: 1.25,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    headlineLarge: TextStyle(
      fontSize: 26,
      height: 1.3,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    headlineMedium: TextStyle(
      fontSize: 24,
      height: 1.3,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    headlineSmall: TextStyle(
      fontSize: 22,
      height: 1.45,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      height: 1.35,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    titleMedium: TextStyle(
      fontSize: 18,
      height: 1.35,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    titleSmall: TextStyle(
      fontSize: 14,
      height: 1.45,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      fontSize: 18,
      height: 1.55,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      height: 1.55,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    ),
    bodySmall: TextStyle(
      fontSize: 12,
      height: 1.45,
      letterSpacing: 0,
      fontWeight: FontWeight.w400,
    ),
    labelLarge: TextStyle(
      fontSize: 15,
      height: 1.35,
      letterSpacing: 0,
      fontWeight: FontWeight.w700,
    ),
    labelMedium: TextStyle(
      fontSize: 12,
      height: 1.35,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
    labelSmall: TextStyle(
      fontSize: 11,
      height: 1.35,
      letterSpacing: 0,
      fontWeight: FontWeight.w600,
    ),
  );
}
