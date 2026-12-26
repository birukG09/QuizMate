/// Placeholder content for the Home Screen until real data is available.
abstract final class HomeSampleData {
  static const String userName = 'Kenan';
  static const String nextExam = 'Biology exam in 9 days';

  static const int cardsDue = 24;
  static const int reviewMinutes = 10;
  static const double reviewProgress = 1 / 3;
  static const String dueDecks = 'From 3 decks: Biology, Accounting, Physics';

  static const List<StudyDeck> decks = [
    StudyDeck('Biology · Cell structure', 18, 24),
    StudyDeck('Accounting · Ledgers', 12, 30),
    StudyDeck('Physics · Waves', 3, 20),
  ];

  static const int streakDays = 5;
}

class StudyDeck {
  const StudyDeck(this.title, this.done, this.total);

  final String title;
  final int done;
  final int total;
}
