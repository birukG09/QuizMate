import 'package:material_ui/material_ui.dart';

/// Holds the active [ThemeMode]. Follows the device setting by default.
class ThemeController extends ValueNotifier<ThemeMode> {
  ThemeController([super.value = ThemeMode.system]);
}

/// Makes the [ThemeController] available to the whole app.
///
/// Read or change the mode from any screen:
/// `ThemeScope.of(context).value = ThemeMode.dark;`
class ThemeScope extends InheritedNotifier<ThemeController> {
  const ThemeScope({
    super.key,
    required ThemeController controller,
    required super.child,
  }) : super(notifier: controller);

  static ThemeController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<ThemeScope>();
    assert(scope != null, 'No ThemeScope found above this widget.');
    return scope!.notifier!;
  }
}
