class Question {
  final String q;
  final List<String> options;
  final int answerIndex; // index of correct option, 0-based

  Question({
    required this.q,
    required this.options,
    required this.answerIndex,
  });

  factory Question.fromJson(Map<String, dynamic> json) => Question(
        q: json['q'],
        options: List<String>.from(json['options']),
        answerIndex: json['answer'],
      );
}

class Quiz {
  final int id;
  final String title;
  final List<Question> questions;
  final int timeMinutes;

  Quiz({
    required this.id,
    required this.title,
    required this.questions,
    required this.timeMinutes,
  });

  factory Quiz.fromJson(Map<String, dynamic> json) => Quiz(
        id: json['id'],
        title: json['title'],
        timeMinutes: json['time_minutes'] ?? 0,
        questions: (json['questions'] as List)
            .map((e) => Question.fromJson(e))
            .toList(),
      );
}
