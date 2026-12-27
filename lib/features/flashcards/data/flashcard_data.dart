import '../models/flashcard_set.dart';

const flashcardSets = [
  FlashcardSet('Cell biology', [
    Flashcard(
      'What is the powerhouse of the cell?',
      'The mitochondrion produces most of the cell’s ATP.',
    ),
    Flashcard(
      'What controls what enters and leaves a cell?',
      'The cell membrane.',
    ),
    Flashcard(
      'Where is most of a eukaryotic cell’s DNA stored?',
      'In the nucleus.',
    ),
  ]),
  FlashcardSet('World geography', [
    Flashcard('What is the largest ocean?', 'The Pacific Ocean.'),
    Flashcard('On which continent is the Sahara?', 'Africa.'),
    Flashcard('What is the capital of Japan?', 'Tokyo.'),
  ]),
];
