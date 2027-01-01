import 'package:material_ui/material_ui.dart';

import '../models/subject.dart';

/// Local mock data until a backend exists.
const subjects = <Subject>[
  Subject(
    title: 'Biology',
    description: 'Cells, genetics and living systems.',
    icon: Icons.biotech,
    materials: [
      StudyMaterial(
        title: 'Cell structure',
        summary: 'The main organelles and their jobs',
        content:
            'The nucleus stores DNA. Mitochondria release energy through '
            'respiration. Ribosomes build proteins.',
      ),
      StudyMaterial(
        title: 'Photosynthesis',
        summary: 'How plants make glucose',
        content:
            'Plants use light energy to turn carbon dioxide and water into '
            'glucose and oxygen. This happens in the chloroplasts.',
      ),
    ],
  ),
  Subject(
    title: 'Mathematics',
    description: 'Algebra, calculus and problem solving.',
    icon: Icons.calculate,
    materials: [
      StudyMaterial(
        title: 'Quadratic equations',
        summary: 'Solving with the formula',
        content:
            'For ax² + bx + c = 0, where a is not zero, '
            'x = (-b ± √(b² - 4ac)) / 2a.',
      ),
    ],
  ),
  Subject(
    title: 'Physics',
    description: 'Motion, forces and energy.',
    icon: Icons.bolt,
    materials: [
      StudyMaterial(
        title: "Newton's laws",
        summary: 'Three laws of motion',
        content:
            '1. An object keeps its state of motion unless a net force acts.\n'
            '2. Force equals mass times acceleration.\n'
            '3. Every action has an equal and opposite reaction.',
      ),
    ],
  ),
  Subject(
    title: 'History',
    description: 'People and events that shaped the world.',
    icon: Icons.account_balance,
    materials: [],
  ),
];
