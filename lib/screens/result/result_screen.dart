import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../models/question.dart';
import '../../models/quiz_result.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/score_circle.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/title_text.dart';
import '../../consts/app_routes.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.result});

  final QuizResult result;

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final quiz = result.quiz;

    return Scaffold(
      appBar: AppBar(title: const Text('Rezultat')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 8),
            const TitleText(label: 'Kraj kviza!', fontSize: 26),
            const SizedBox(height: 24),
            Center(
              child: ScoreCircle(
                score: result.score,
                maxScore: quiz.maxScore,
              ),
            ),
            const SizedBox(height: 16),
            SubtitleText(
              label: auth.isLoggedIn
                  ? 'Rezultat je sačuvan na tvom nalogu.'
                  : 'Igrao si kao gost, rezultat se ne beleži.',
            ),
            const SizedBox(height: 24),
            for (int i = 0; i < quiz.questions.length; i++)
              _LevelRow(
                question: quiz.questions[i],
                correct: result.correctAnswers[i],
              ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () => Navigator.pushNamed(context, AppRoutes.leaderboard),
              icon: const Icon(Icons.leaderboard),
              label: const Text('Leaderboard'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Nazad na početnu'),
            ),
            if (auth.isGuest)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: SubtitleText(
                  label: 'Napravi nalog da ti se rezultati beleže.',
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _LevelRow extends StatelessWidget {
  const _LevelRow({required this.question, required this.correct});

  final Question question;
  final List<String> correct;

  @override
  Widget build(BuildContext context) {
    final required = question.requiredAnswers;
    final found = correct.length;
    final points = found * question.pointsPerAnswer;

    final Color color;
    if (found == required) {
      color = AppColors.primary;
    } else if (found > 0) {
      color = AppColors.gold;
    } else {
      color = AppColors.error;
    }

    final missed = question.answers
        .where((a) => !correct.contains(a))
        .take(3)
        .toList();

    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    question.prompt,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  '$found/$required',
                  style: TextStyle(color: color, fontWeight: FontWeight.bold),
                ),
                const SizedBox(width: 12),
                Text(
                    '+$points',
                    style: const TextStyle(
                    color: AppColors.gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            if (correct.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                correct.join(', '),
                style: const TextStyle(color: AppColors.primary, fontSize: 13),
              ),
            ],
            if (found < required && missed.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                'Primeri: ${missed.join(', ')}',
                style: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 13,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}