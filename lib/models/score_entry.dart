class ScoreEntry {
  final String userId;
  final String username;
  final String quizId;
  final int points;

  const ScoreEntry({
    required this.userId,
    required this.username,
    required this.quizId,
    required this.points,
  });

  Map<String, dynamic> toMap() => {
        'userId': userId,
        'username': username,
        'quizId': quizId,
        'points': points,
      };

  factory ScoreEntry.fromMap(Map<String, dynamic> map) => ScoreEntry(
        userId: map['userId'] as String,
        username: map['username'] as String,
        quizId: map['quizId'] as String,
        points: map['points'] as int,
      );
}