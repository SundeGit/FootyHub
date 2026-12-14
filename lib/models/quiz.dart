import 'question.dart';

class Quiz {
  final String id;
  final String date;
  final List<Question> questions;

  const Quiz({
    required this.id,
    required this.date,
    required this.questions,
  });

  int get maxScore => questions.fold(
        0,
        (sum, q) => sum + q.requiredAnswers * q.pointsPerAnswer,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'date': date,
        'questions': questions.map((q) => q.toMap()).toList(),
      };

  factory Quiz.fromMap(Map<String, dynamic> map) => Quiz(
        id: map['id'] as String,
        date: map['date'] as String,
        questions: (map['questions'] as List)
            .map((q) => Question.fromMap(Map<String, dynamic>.from(q)))
            .toList(),
      );
}