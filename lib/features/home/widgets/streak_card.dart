import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../shared/widgets/app_card.dart';

class StreakCard extends StatelessWidget {
  const StreakCard({super.key, required this.days});

  final int days;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return AppCard(
      padding: const EdgeInsets.fromLTRB(16, 10, 20, 12),
      child: Row(
        spacing: AppSpacing.md,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: AppSpacing.xs,
              children: [
                Text(
                  '$days-day streak',
                  style: theme.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 20 / 14,
                  ),
                ),
                Text(
                  'Keep showing up',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          ExcludeSemantics(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 7,
              children: [
                for (var day = 0; day < 7; day++)
                  Container(
                    width: 12,
                    height: 12,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: day < days ? colors.primary : null,
                      border: day < days
                          ? null
                          : Border.all(color: colors.outline),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
