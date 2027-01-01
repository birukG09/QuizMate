import '../models/quiz.dart';

const quizzes = [
  Quiz('Cell biology basics', [
    QuizQuestion('Which organelle produces most cellular ATP?', [
      'Nucleus',
      'Mitochondrion',
      'Ribosome',
    ], 1),
    QuizQuestion('What surrounds the cell?', [
      'Cell membrane',
      'Chromosome',
      'Nucleolus',
    ], 0),
    QuizQuestion('Where is most eukaryotic DNA stored?', [
      'Cytoplasm',
      'Nucleus',
      'Golgi apparatus',
    ], 1),
  ]),
  Quiz('World geography basics', [
    QuizQuestion('Which is the largest ocean?', [
      'Atlantic',
      'Indian',
      'Pacific',
    ], 2),
    QuizQuestion('Where is the Sahara?', ['Africa', 'Asia', 'Europe'], 0),
    QuizQuestion('What is the capital of Japan?', [
      'Kyoto',
      'Tokyo',
      'Osaka',
    ], 1),
  ]),
];
