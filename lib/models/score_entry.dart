class ScoreEntry {
  final String userId;
  final String username;
  final String quizDate;
  final int points;

  const ScoreEntry({
    required this.userId,
    required this.username,
    required this.quizDate,
    required this.points,
  });

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'username': username,
        'quizDate': quizDate,
        'points': points,
      };

  factory ScoreEntry.fromMap(Map<String, dynamic> map) => ScoreEntry(
        userId: map['userId'] as String,
        username: map['username'] as String,
        quizDate: map['quizDate'] as String,
        points: map['points'] as int,
      );
}