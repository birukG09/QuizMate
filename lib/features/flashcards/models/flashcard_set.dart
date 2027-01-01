class Flashcard {
  const Flashcard(this.question, this.answer);

  final String question;
  final String answer;
}

class FlashcardSet {
  const FlashcardSet(this.title, this.cards);

  final String title;
  final List<Flashcard> cards;
}
