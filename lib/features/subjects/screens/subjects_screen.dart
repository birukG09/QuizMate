import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../data/subject_data.dart';
import '../widgets/subject_card.dart';
import 'subject_details_screen.dart';

class SubjectsScreen extends StatelessWidget {
  const SubjectsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Subjects')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: ListView.separated(
            padding: const EdgeInsets.all(AppSpacing.xl),
            itemCount: subjects.length,
            separatorBuilder: (_, _) => const SizedBox(height: AppSpacing.md),
            itemBuilder: (context, index) {
              final subject = subjects[index];
              return SubjectCard(
                icon: subject.icon,
                title: subject.title,
                description: subject.description,
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => SubjectDetailsScreen(subject: subject),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
