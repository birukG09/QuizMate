class QuizQuestion {
  const QuizQuestion(this.prompt, this.options, this.correctIndex);

  final String prompt;
  final List<String> options;
  final int correctIndex;
}

class Quiz {
  const Quiz(this.title, this.questions);

  final String title;
  final List<QuizQuestion> questions;
}
