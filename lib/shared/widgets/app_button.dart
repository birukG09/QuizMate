import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_dimensions.dart';

enum AppButtonVariant {
  /// The main action on a screen. Use once per screen where possible.
  primary,

  /// A supporting action on a light green fill, such as "Review".
  secondary,

  /// A lower-priority action next to a primary one.
  outlined,

  /// The least prominent action, such as "Skip".
  text,
}

/// The application's button. Pass a null [onPressed] to disable it.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.variant = AppButtonVariant.primary,
    this.icon,
    this.isLoading = false,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final AppButtonVariant variant;
  final IconData? icon;

  /// Shows a spinner and ignores taps while work is in progress.
  final bool isLoading;

  /// Whether the button fills the available width.
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final onPressed = isLoading ? null : this.onPressed;
    final labelWidget = Text(label, textAlign: TextAlign.center);
    final iconWidget = isLoading
        ? const _ButtonSpinner()
        : icon == null
        ? null
        : Icon(icon);

    final button = switch (variant) {
      AppButtonVariant.primary => FilledButton.icon(
        onPressed: onPressed,
        icon: iconWidget,
        label: labelWidget,
      ),
      AppButtonVariant.secondary => FilledButton.tonalIcon(
        onPressed: onPressed,
        icon: iconWidget,
        label: labelWidget,
      ),
      AppButtonVariant.outlined => OutlinedButton.icon(
        onPressed: onPressed,
        icon: iconWidget,
        label: labelWidget,
      ),
      AppButtonVariant.text => TextButton.icon(
        onPressed: onPressed,
        icon: iconWidget,
        label: labelWidget,
      ),
    };

    return expand ? SizedBox(width: double.infinity, child: button) : button;
  }
}

class _ButtonSpinner extends StatelessWidget {
  const _ButtonSpinner();

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: AppSizes.iconSm,
      child: CircularProgressIndicator(
        strokeWidth: AppSizes.focusedBorderWidth,
        color: IconTheme.of(context).color,
      ),
    );
  }
}
