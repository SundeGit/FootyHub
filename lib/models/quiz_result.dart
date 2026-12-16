import 'quiz.dart';

class QuizResult {
  final Quiz quiz;
  final List<List<String>> correctAnswers;
  final int score;

  const QuizResult({
    required this.quiz,
    required this.correctAnswers,
    required this.score,
  });
}