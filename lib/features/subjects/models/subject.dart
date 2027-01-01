import 'package:material_ui/material_ui.dart';

class StudyMaterial {
  const StudyMaterial({
    required this.title,
    required this.summary,
    required this.content,
  });

  final String title;
  final String summary;
  final String content;
}

class Subject {
  const Subject({
    required this.title,
    required this.description,
    required this.icon,
    required this.materials,
  });

  final String title;
  final String description;
  final IconData icon;
  final List<StudyMaterial> materials;
}
