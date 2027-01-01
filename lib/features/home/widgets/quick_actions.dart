import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../shared/widgets/app_card.dart';
import 'design_icon.dart';
import 'icon_tile.dart';

/// "Scan notes" and "Import" tiles. They stack on narrow screens or with large
/// text.
class QuickActions extends StatelessWidget {
  const QuickActions({super.key, required this.onScan, required this.onImport});

  final VoidCallback onScan;
  final VoidCallback onImport;

  /// Narrowest width for two tiles side by side at the default text size.
  static const double _minRowWidth = 280;

  @override
  Widget build(BuildContext context) {
    final minRowWidth = MediaQuery.textScalerOf(context).scale(_minRowWidth);
    final scan = _ActionTile(
      icon: DesignGlyph.camera,
      label: 'Scan notes',
      onTap: onScan,
    );
    final upload = _ActionTile(
      icon: DesignGlyph.image,
      label: 'Import photo / PDF',
      onTap: onImport,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < minRowWidth) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [scan, upload],
          );
        }
        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: AppSpacing.md,
            children: [
              Expanded(child: scan),
              Expanded(child: upload),
            ],
          ),
        );
      },
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final DesignGlyph icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: ConstrainedBox(
        // 80 high including the card's padding.
        constraints: const BoxConstraints(minHeight: 56),
        child: Row(
          spacing: AppSpacing.md,
          children: [
            IconTile(icon),
            Expanded(
              child: Text(
                label,
                style: Theme.of(context).textTheme.titleSmall
                    ?.copyWith(fontWeight: FontWeight.w700, height: 20 / 14),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
