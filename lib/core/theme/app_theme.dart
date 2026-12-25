import 'package:material_ui/material_ui.dart';

import '../constants/app_dimensions.dart';
import 'app_colors.dart';
import 'app_semantic_colors.dart';
import 'app_typography.dart';

/// The application's light and dark themes.
abstract final class AppTheme {
  static final ThemeData light = _build(
    AppColors.light,
    AppSemanticColors.light,
  );

  static final ThemeData dark = _build(AppColors.dark, AppSemanticColors.dark);

  static ThemeData _build(ColorScheme colors, AppSemanticColors semantic) {
    final base = ThemeData(
      colorScheme: colors,
      fontFamily: AppTypography.fontFamily,
      textTheme: AppTypography.textTheme,
      extensions: [semantic],
    );
    final text = base.textTheme;

    // Cards are white in light mode and one step above the page in dark mode.
    final cardColor = colors.brightness == Brightness.light
        ? colors.surfaceContainerLowest
        : colors.surfaceContainerLow;

    final buttonShape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.button),
    );
    const buttonMinimumSize = Size(
      AppSizes.minTapTarget,
      AppSizes.minTapTarget,
    );
    const buttonPadding = EdgeInsets.symmetric(horizontal: AppSpacing.xl);

    OutlineInputBorder inputBorder([BorderSide side = BorderSide.none]) {
      return OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        borderSide: side,
      );
    }

    return base.copyWith(
      appBarTheme: AppBarThemeData(
        backgroundColor: colors.surface,
        foregroundColor: colors.onSurface,
        centerTitle: false,
        titleTextStyle: text.titleMedium?.copyWith(
          fontSize: AppTypography.appBarTitleSize,
        ),
      ),
      cardTheme: CardThemeData(
        color: cardColor,
        elevation: 0,
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          side: BorderSide(color: colors.outlineVariant),
        ),
      ),
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          minimumSize: buttonMinimumSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: colors.secondary,
          minimumSize: buttonMinimumSize,
          padding: buttonPadding,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ).copyWith(
          // Disabled buttons fall back to Material's default border.
          side: WidgetStateProperty.resolveWith<BorderSide?>(
            (states) => states.contains(WidgetState.disabled)
                ? null
                : BorderSide(color: colors.primary),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: colors.secondary,
          minimumSize: buttonMinimumSize,
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      segmentedButtonTheme: SegmentedButtonThemeData(
        style: SegmentedButton.styleFrom(
          side: BorderSide(color: colors.outlineVariant),
          minimumSize: buttonMinimumSize,
          shape: buttonShape,
          textStyle: text.labelLarge,
        ),
      ),
      inputDecorationTheme: InputDecorationThemeData(
        filled: true,
        fillColor: colors.surfaceContainer,
        hintStyle: text.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
        prefixIconColor: colors.onSurfaceVariant,
        suffixIconColor: colors.onSurfaceVariant,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.md,
        ),
        border: inputBorder(),
        enabledBorder: inputBorder(),
        disabledBorder: inputBorder(),
        focusedBorder: inputBorder(
          BorderSide(
            color: colors.primary,
            width: AppSizes.focusedBorderWidth,
          ),
        ),
        errorBorder: inputBorder(BorderSide(color: colors.error)),
        focusedErrorBorder: inputBorder(
          BorderSide(color: colors.error, width: AppSizes.focusedBorderWidth),
        ),
      ),
      progressIndicatorTheme: ProgressIndicatorThemeData(
        linearTrackColor: colors.surfaceContainerHighest,
        linearMinHeight: AppSizes.progressBarHeight,
        borderRadius: BorderRadius.circular(AppRadius.full),
      ),
    );
  }
}
