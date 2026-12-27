import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../../../core/theme/app_semantic_colors.dart';
import '../../../shared/widgets/app_button.dart';
import '../../../shared/widgets/app_card.dart';
import '../../../shared/widgets/study_list.dart';
import '../data/quiz_data.dart';
import '../models/quiz.dart';

class QuizzesScreen extends StatelessWidget {
  const QuizzesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return StudyList(
      title: 'Quizzes',
      items: [
        for (final quiz in quizzes)
          StudyListItem(quiz.title, '${quiz.questions.length} questions', () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => QuizTakingScreen(quiz: quiz),
              ),
            );
          }),
      ],
    );
  }
}

class QuizTakingScreen extends StatefulWidget {
  const QuizTakingScreen({super.key, required this.quiz});

  final Quiz quiz;

  @override
  State<QuizTakingScreen> createState() => _QuizTakingScreenState();
}

class _QuizTakingScreenState extends State<QuizTakingScreen> {
  int index = 0;
  bool completed = false;
  final answers = <int, int>{};

  void restart() => setState(() {
    index = 0;
    completed = false;
    answers.clear();
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final count = widget.quiz.questions.length;
    final question = widget.quiz.questions[index];
    final score = answers.entries
        .where(
          (entry) =>
              widget.quiz.questions[entry.key].correctIndex == entry.value,
        )
        .length;
    return Scaffold(
      appBar: AppBar(title: Text(widget.quiz.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: completed
                ? [
                    AppCard(
                      color: AppSemanticColors.of(context).successContainer,
                      child: Column(
                        spacing: AppSpacing.lg,
                        children: [
                          Text(
                            'Quiz results',
                            style: theme.textTheme.headlineSmall,
                          ),
                          Text(
                            '$score / $count correct',
                            style: theme.textTheme.titleLarge,
                          ),
                          Text('${(score / count * 100).round()}% score'),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xl),
                    AppButton(
                      label: 'Try again',
                      onPressed: restart,
                      expand: true,
                    ),
                    const SizedBox(height: AppSpacing.md),
                    AppButton(
                      label: 'Back to quizzes',
                      variant: AppButtonVariant.outlined,
                      onPressed: () => Navigator.of(context).pop(),
                      expand: true,
                    ),
                  ]
                : [
                    Text(
                      'Question ${index + 1} of $count',
                      style: theme.textTheme.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    LinearProgressIndicator(value: (index + 1) / count),
                    const SizedBox(height: AppSpacing.xl),
                    Text(question.prompt, style: theme.textTheme.headlineSmall),
                    const SizedBox(height: AppSpacing.xl),
                    for (var i = 0; i < question.options.length; i++) ...[
                      AppCard(
                        isSelected: answers[index] == i,
                        onTap: () => setState(() => answers[index] = i),
                        child: Row(
                          spacing: AppSpacing.md,
                          children: [
                            Text(
                              '${String.fromCharCode(65 + i)}.',
                              style: theme.textTheme.titleMedium,
                            ),
                            Expanded(
                              child: Text(
                                question.options[i],
                                style: theme.textTheme.bodyLarge,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                    ],
                    Wrap(
                      spacing: AppSpacing.md,
                      runSpacing: AppSpacing.md,
                      alignment: WrapAlignment.spaceBetween,
                      children: [
                        AppButton(
                          label: 'Previous',
                          variant: AppButtonVariant.outlined,
                          onPressed: index > 0
                              ? () => setState(() => index--)
                              : null,
                        ),
                        AppButton(
                          label: index == count - 1 ? 'See results' : 'Next',
                          onPressed: answers.containsKey(index)
                              ? () => setState(() {
                                  if (index == count - 1) {
                                    completed = true;
                                  } else {
                                    index++;
                                  }
                                })
                              : null,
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
