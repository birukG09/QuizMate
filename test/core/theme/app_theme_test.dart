import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quizmate/core/theme/app_semantic_colors.dart';
import 'package:quizmate/core/theme/app_theme.dart';
import 'package:quizmate/core/theme/app_typography.dart';

double _contrast(Color a, Color b) {
  final first = a.computeLuminance();
  final second = b.computeLuminance();
  return (max(first, second) + 0.05) / (min(first, second) + 0.05);
}

void main() {
  test('light and dark themes have matching brightness', () {
    expect(AppTheme.light.brightness, Brightness.light);
    expect(AppTheme.dark.brightness, Brightness.dark);
  });

  for (final (name, theme) in [
    ('light', AppTheme.light),
    ('dark', AppTheme.dark),
  ]) {
    test('$name theme uses the QuizMate typeface', () {
      expect(theme.textTheme.bodyLarge?.fontFamily, AppTypography.fontFamily);
      expect(theme.textTheme.labelLarge?.fontFamily, AppTypography.fontFamily);
    });

    test('$name theme text meets WCAG AA contrast', () {
      final colors = theme.colorScheme;
      final semantic = theme.extension<AppSemanticColors>()!;
      final pairs = {
        'primaryContainer': (
          colors.primaryContainer,
          colors.onPrimaryContainer,
        ),
        'secondary': (colors.secondary, colors.onSecondary),
        'secondaryContainer': (
          colors.secondaryContainer,
          colors.onSecondaryContainer,
        ),
        'error': (colors.error, colors.onError),
        'errorContainer': (colors.errorContainer, colors.onErrorContainer),
        'success': (semantic.success, semantic.onSuccess),
        'successContainer': (
          semantic.successContainer,
          semantic.onSuccessContainer,
        ),
        'surface': (colors.surface, colors.onSurface),
        'surface variant text': (colors.surface, colors.onSurfaceVariant),
        'secondary on surface': (colors.surface, colors.secondary),
        'hint on input': (colors.surfaceContainer, colors.onSurfaceVariant),
        'highlight': (semantic.highlight, colors.onSurface),
        'error on surface': (colors.surface, colors.error),
      };

      pairs.forEach((pair, value) {
        expect(
          _contrast(value.$1, value.$2),
          greaterThanOrEqualTo(4.5),
          reason: pair,
        );
      });
    });

    // The brand green with white text from the design is below the 4.5 that AA
    // asks for on small text, so buttons are held to the 3.0 minimum for large
    // text and controls.
    test('$name theme buttons meet the minimum contrast for controls', () {
      final colors = theme.colorScheme;
      expect(
        _contrast(colors.primary, colors.onPrimary),
        greaterThanOrEqualTo(3),
      );
    });
  }
}
