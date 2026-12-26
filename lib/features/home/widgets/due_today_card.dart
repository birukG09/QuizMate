import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_card.dart';
import 'design_icon.dart';
import 'icon_tile.dart';

class DueTodayCard extends StatelessWidget {
  const DueTodayCard({
    super.key,
    required this.cardsDue,
    required this.minutes,
    required this.progress,
    required this.source,
    required this.onStartReview,
  });

  final int cardsDue;
  final int minutes;
  final double progress;
  final String source;
  final VoidCallback onStartReview;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;

    return AppCard(
      padding: const EdgeInsets.fromLTRB(20, 17, 20, 19),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: AppSpacing.md,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 6,
                  children: [
                    Text(
                      'DUE TODAY',
                      style: text.labelMedium?.copyWith(
                        color: theme.colorScheme.secondary,
                        fontWeight: FontWeight.w800,
                        height: 17 / 12,
                      ),
                    ),
                    Text(
                      '$cardsDue cards · about $minutes min',
                      style: text.titleLarge?.copyWith(height: 28 / 20),
                    ),
                  ],
                ),
              ),
              const Padding(
                padding: EdgeInsets.only(top: 3),
                child: IconTile(DesignGlyph.brain, padding: 10),
              ),
            ],
          ),
          const SizedBox(height: 14),
          LinearProgressIndicator(
            value: progress,
            semanticsLabel: 'Review progress',
          ),
          const SizedBox(height: 7),
          Text(
            source,
            style: text.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 15),
          AppButton(
            label: 'Start review',
            onPressed: onStartReview,
            expand: true,
          ),
        ],
      ),
    );
  }
}
