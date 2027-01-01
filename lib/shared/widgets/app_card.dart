import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_dimensions.dart';

/// The application's container for grouped content. Tappable when [onTap] is
/// set.
class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.onTap,
    this.isSelected = false,
    this.color,
    this.padding = const EdgeInsets.all(AppSpacing.lg),
  });

  final Widget child;
  final VoidCallback? onTap;

  /// Highlights the card as the chosen option, for example a quiz answer.
  final bool isSelected;

  /// Overrides the theme's card color. Pass a theme color, for example
  /// `colorScheme.errorContainer` for a wrong answer.
  final Color? color;

  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final content = Padding(padding: padding, child: child);

    return Card(
      color: color ?? (isSelected ? colors.primaryContainer : null),
      shape: isSelected
          ? RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.lg),
              side: BorderSide(color: colors.primary),
            )
          : null,
      child: onTap == null
          ? content
          : Semantics(
              button: true,
              selected: isSelected,
              child: InkWell(onTap: onTap, child: content),
            ),
    );
  }
}
