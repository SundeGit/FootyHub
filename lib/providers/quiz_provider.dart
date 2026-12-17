import 'package:flutter/material.dart';
import '../models/app_user.dart';
import '../models/quiz.dart';
import '../models/score_entry.dart';
import '../services/mock_data.dart';
import '../services/quiz_service.dart';

class QuizProvider extends ChangeNotifier {
  QuizProvider(this._service);

  final QuizService _service;

  final Quiz todayQuiz = MockData.todayQuiz;

  int? _todayScore;

  bool get hasPlayedToday => _todayScore != null;
  int? get todayScore => _todayScore;

  Future<void> loadForUser(AppUser? user) async {
    _todayScore = user == null
        ? null
        : await _service.getUserScore(userId: user.id, quizId: todayQuiz.id);
    notifyListeners();
  }

  void reset() {
    _todayScore = null;
    notifyListeners();
  }

  Future<void> finishQuiz(int score, AppUser? user) async {
    _todayScore = score;
    notifyListeners();
    if (user != null) {
      await _service.saveScore(ScoreEntry(
        userId: user.id,
        username: user.username,
        quizId: todayQuiz.id,
        points: score,
      ));
    }
  }
}