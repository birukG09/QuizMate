import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_dimensions.dart';
import '../models/subject.dart';

class StudyMaterialScreen extends StatelessWidget {
  const StudyMaterialScreen({super.key, required this.material});

  final StudyMaterial material;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(material.title)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: AppSizes.maxContentWidth),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: SizedBox(
              width: double.infinity,
              child: Text(
                material.content,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
