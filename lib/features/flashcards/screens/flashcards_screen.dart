import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/study_list.dart';
import '../data/flashcard_data.dart';
import '../models/flashcard_set.dart';

class FlashcardsScreen extends StatelessWidget {
  const FlashcardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StudyList(
      title: 'Flashcards',
      items: [
        for (final set in flashcardSets)
          StudyListItem(set.title, '${set.cards.length} cards', () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => FlashcardStudyScreen(set: set),
              ),
            );
          }),
      ],
    );
  }
}

class FlashcardStudyScreen extends StatefulWidget {
  const FlashcardStudyScreen({super.key, required this.set});

  final FlashcardSet set;

  @override
  State<FlashcardStudyScreen> createState() => _FlashcardStudyScreenState();
}

class _FlashcardStudyScreenState extends State<FlashcardStudyScreen> {
  int index = 0;
  bool flipped = false;

  void move(int delta) => setState(() {
    index += delta;
    flipped = false;
  });

  @override
  Widget build(BuildContext context) {
    final card = widget.set.cards[index];
    final count = widget.set.cards.length;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.set.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              Text(
                'Card ${index + 1} of $count',
                style: theme.textTheme.titleSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              LinearProgressIndicator(value: (index + 1) / count),
              const SizedBox(height: AppSpacing.xl),
              AppCard(
                color: theme.colorScheme.primaryContainer,
                onTap: () => setState(() => flipped = !flipped),
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(minHeight: 200),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: AppSpacing.lg,
                    children: [
                      Text(
                        flipped ? 'Answer' : 'Question',
                        style: theme.textTheme.labelLarge,
                      ),
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) =>
                            AnimatedBuilder(
                              animation: animation,
                              child: child,
                              builder: (context, child) => Transform(
                                alignment: Alignment.center,
                                transform: Matrix4.rotationY(
                                  (1 - animation.value) * 1.57,
                                ),
                                child: child,
                              ),
                            ),
                        child: Text(
                          flipped ? card.answer : card.question,
                          key: ValueKey((index, flipped)),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.headlineSmall?.copyWith(
                            color: theme.colorScheme.onPrimaryContainer,
                          ),
                        ),
                      ),
                      Text('Tap to flip', style: theme.textTheme.labelMedium),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                alignment: WrapAlignment.spaceBetween,
                children: [
                  AppButton(
                    label: 'Previous',
                    variant: AppButtonVariant.outlined,
                    onPressed: index > 0 ? () => move(-1) : null,
                  ),
                  AppButton(
                    label: 'Next',
                    onPressed: index < count - 1 ? () => move(1) : null,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
