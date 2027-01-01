import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import 'design_icon.dart';

/// Greeting, backup status and notifications.
class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    required this.userName,
    required this.subtitle,
    required this.onNotifications,
  });

  final String userName;
  final String subtitle;
  final VoidCallback onNotifications;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    // The actions move under the greeting when there is not enough width.
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: AppSpacing.xs,
          children: [
            Text(
              'Hi, $userName',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                height: 34 / 24,
              ),
            ),
            Text(
              subtitle,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
                height: 20 / 14,
              ),
            ),
          ],
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            DecoratedBox(
              decoration: BoxDecoration(
                color: colors.primaryContainer,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: 8.5,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 5,
                  children: [
                    Icon(Icons.circle, size: 8, color: colors.primary),
                    Text(
                      'Backed up',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: colors.secondary,
                        fontWeight: FontWeight.w700,
                        height: 16 / 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Semantics(
              button: true,
              label: 'Notifications',
              child: InkResponse(
                onTap: onNotifications,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(23, 14, 5, 14),
                  child: DesignIcon(DesignGlyph.bell, color: colors.onSurface),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
