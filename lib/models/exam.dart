class Question {
  final String id;
  final String text;
  final List<String> options;
  final int correctOptionIndex;

  Question({
    required this.id,
    required this.text,
    required this.options,
    required this.correctOptionIndex,
  });
}

class Exam {
  final String id;
  final String title;
  final String subject;
  final int durationMinutes;
  final List<Question> questions;

  Exam({
    required this.id,
    required this.title,
    required this.subject,
    required this.durationMinutes,
    required this.questions,
  });
}
