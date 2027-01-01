# quizmate

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Design system

Screens should take their styling from the theme instead of hardcoding it.

| Need | Use |
| --- | --- |
| Colors | `Theme.of(context).colorScheme` |
| Correct-answer and highlight colors | `AppSemanticColors.of(context)` |
| Text styles | `Theme.of(context).textTheme` |
| Spacing, corner radii, sizes | `AppSpacing`, `AppRadius`, `AppSizes` in `core/constants/app_dimensions.dart` |
| Buttons, cards, inputs | `AppButton`, `AppCard`, `AppTextField` in `shared/widgets/` |
| Light, dark or system mode | `ThemeScope.of(context).value = ThemeMode.dark` |

`ThemePreviewScreen` shows everything in one place.
