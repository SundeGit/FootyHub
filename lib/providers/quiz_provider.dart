import 'package:flutter/material.dart';
import '../models/quiz.dart';
import '../services/mock_data.dart';

class QuizProvider extends ChangeNotifier {
  final Quiz todayQuiz = MockData.todayQuiz;

  int? _todayScore;

  bool get hasPlayedToday => _todayScore != null;
  int? get todayScore => _todayScore;

  void finishQuiz(int score) {
    _todayScore = score;
    notifyListeners();
  }
}