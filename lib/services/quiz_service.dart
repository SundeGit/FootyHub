import '../models/leaderboard_row.dart';
import '../models/quiz.dart';
import '../models/score_entry.dart';
import 'mock_data.dart';

abstract class QuizService {
  Future<Quiz> getTodayQuiz();
  Future<int?> getUserScore({required String userId, required String quizId});
  Future<void> saveScore(ScoreEntry entry);
  Future<List<LeaderboardRow>> getDailyLeaderboard(String quizId);
  Future<List<LeaderboardRow>> getGlobalLeaderboard();
}

class MockQuizService implements QuizService {
  final List<ScoreEntry> _scores = List.of(MockData.scores);

  @override
  Future<Quiz> getTodayQuiz() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return MockData.todayQuiz;
  }

  @override
  Future<int?> getUserScore({
    required String userId,
    required String quizId,
  }) async {
    for (final s in _scores) {
      if (s.userId == userId && s.quizId == quizId) return s.points;
    }
    return null;
  }

  @override
  Future<void> saveScore(ScoreEntry entry) async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    final exists = _scores.any(
      (s) => s.userId == entry.userId && s.quizId == entry.quizId,
    );
    if (!exists) _scores.add(entry);
  }

  @override
  Future<List<LeaderboardRow>> getDailyLeaderboard(String quizId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final rows = _scores
        .where((s) => s.quizId == quizId)
        .map((s) => LeaderboardRow(
              userId: s.userId,
              username: s.username,
              points: s.points,
            ))
        .toList()
      ..sort((a, b) => b.points.compareTo(a.points));
    return rows;
  }

  @override
  Future<List<LeaderboardRow>> getGlobalLeaderboard() async {
    await Future.delayed(const Duration(milliseconds: 300));
    final totals = <String, int>{};
    final names = <String, String>{};
    for (final s in _scores) {
      totals[s.userId] = (totals[s.userId] ?? 0) + s.points;
      names[s.userId] = s.username;
    }
    final rows = totals.entries
        .map((e) => LeaderboardRow(
              userId: e.key,
              username: names[e.key]!,
              points: e.value,
            ))
        .toList()
      ..sort((a, b) => b.points.compareTo(a.points));
    return rows;
  }
}