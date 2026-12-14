import '../consts/game_rules.dart';

class Question {
  final String id;
  final int level;
  final String prompt;
  final List<String> answers;

  const Question({
    required this.id,
    required this.level,
    required this.prompt,
    required this.answers,
  });

  int get requiredAnswers => level;
  int get pointsPerAnswer => GameRules.pointsForLevel(level);
  int get timeLimitSeconds => GameRules.secondsForLevel(level);

  Map<String, dynamic> toMap() => {
        'id': id,
        'level': level,
        'prompt': prompt,
        'answers': answers,
      };

  factory Question.fromMap(Map<String, dynamic> map) => Question(
        id: map['id'] as String,
        level: map['level'] as int,
        prompt: map['prompt'] as String,
        answers: List<String>.from(map['answers'] as List),
      );
}
