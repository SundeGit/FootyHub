import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../consts/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../widgets/pyramid.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final quizProvider = context.watch<QuizProvider>();
    final quiz = quizProvider.todayQuiz;

    return Scaffold(
      appBar: AppBar(
        title: const Text('FootyHub'),
        actions: [
          IconButton(
            tooltip: auth.isLoggedIn ? 'Odjavi se' : 'Prijavi se',
            icon: Icon(auth.isLoggedIn ? Icons.logout : Icons.account_circle),
            onPressed: () async {
              final navigator = Navigator.of(context);
              final auth = context.read<AuthProvider>();
              final wasLoggedIn = auth.isLoggedIn;

              navigator.pushReplacementNamed(AppRoutes.auth);

              if (wasLoggedIn) {
                await Future.delayed(const Duration(milliseconds: 400));
                await auth.logout();
              }
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            Text(
              auth.isLoggedIn
                  ? 'Zdravo, ${auth.user!.username}!'
                  : 'Zdravo, gostu!',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            const SubtitleText(
              label: 'Spreman za današnji kviz?',
              textAlign: TextAlign.start,
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const TitleText(label: 'Današnji kviz'),
                    const SizedBox(height: 4),
                    SubtitleText(label: quiz.date),
                    const SizedBox(height: 20),
                    const PyramidPreview(),
                    const SizedBox(height: 20),
                    if (quizProvider.hasPlayedToday)
                      Text(
                        'Odigrano: ${quizProvider.todayScore} / ${quiz.maxScore} poena',
                        style: const TextStyle(
                          color: AppColors.gold,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    else
                      const SubtitleText(label: 'Još nisi igrao danas'),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: quizProvider.hasPlayedToday
                          ? null
                          : () => Navigator.pushNamed(context, AppRoutes.quiz),
                      child: const Text('Igraj'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.leaderboard),
              icon: const Icon(Icons.leaderboard),
              label: const Text('Leaderboard'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            if (auth.isGuest) ...[
              const SizedBox(height: 16),
              const SubtitleText(
                label: 'Igraš kao gost. Tvoj rezultat se neće beležiti na leaderboardu.',
              ),
            ],
          ],
        ),
      ),
    );
  }
}
