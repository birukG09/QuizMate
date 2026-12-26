import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import 'design_icon.dart';

/// An icon on a light green square.
class IconTile extends StatelessWidget {
  const IconTile(
    this.glyph, {
    super.key,
    this.padding = AppSpacing.sm,
    this.radius = AppRadius.md,
  });

  final DesignGlyph glyph;
  final double padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(radius),
      ),
      child: Padding(
        padding: EdgeInsets.all(padding),
        child: DesignIcon(glyph, color: colors.onPrimaryContainer),
      ),
    );
  }
}
