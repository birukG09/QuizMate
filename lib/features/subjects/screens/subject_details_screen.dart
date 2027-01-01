import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../models/subject.dart';
import '../widgets/subject_card.dart';
import 'study_material_screen.dart';

class SubjectDetailsScreen extends StatelessWidget {
  const SubjectDetailsScreen({super.key, required this.subject});

  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(subject.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            children: [
              Text(subject.description, style: theme.textTheme.bodyMedium),
              const SizedBox(height: AppSpacing.lg),
              Text('Study materials', style: theme.textTheme.titleMedium),
              const SizedBox(height: AppSpacing.md),
              if (subject.materials.isEmpty)
                const Text('No study materials yet.'),
              for (final material in subject.materials)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: SubjectCard(
                    icon: Icons.description,
                    title: material.title,
                    description: material.summary,
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => StudyMaterialScreen(material: material),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
