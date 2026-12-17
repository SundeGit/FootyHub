import 'package:flutter/material.dart';
import '../models/leaderboard_row.dart';
import '../services/quiz_service.dart';

class LeaderboardProvider extends ChangeNotifier {
  LeaderboardProvider(this._service);

  final QuizService _service;

  List<LeaderboardRow> _daily = [];
  List<LeaderboardRow> _global = [];
  bool _isLoading = false;
  String? _error;

  List<LeaderboardRow> get daily => _daily;
  List<LeaderboardRow> get global => _global;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> load(String quizId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();
    try {
      final results = await Future.wait([
        _service.getDailyLeaderboard(quizId),
        _service.getGlobalLeaderboard(),
      ]);
      _daily = results[0];
      _global = results[1];
    } catch (_) {
      _error = 'Rezultati ne mogu biti učitani. Pokušaj ponovo.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}