import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../consts/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../widgets/subtitle_text.dart';
import '../../widgets/title_text.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  Future<void> _leave(BuildContext context) async {
    final navigator = Navigator.of(context);
    final auth = context.read<AuthProvider>();
    final quiz = context.read<QuizProvider>();
    final wasLoggedIn = auth.isLoggedIn;

    navigator.pushNamedAndRemoveUntil(AppRoutes.auth, (_) => false);

    if (wasLoggedIn) {
      await Future.delayed(const Duration(milliseconds: 400));
      await auth.logout();
    }
    quiz.reset();
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final quiz = context.watch<QuizProvider>();
    final user = auth.user;

    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const SizedBox(height: 8),
            const Center(
              child: CircleAvatar(
                radius: 48,
                backgroundColor: AppColors.card,
                child: Icon(Icons.person, size: 56, color: AppColors.primary),
              ),
            ),
            const SizedBox(height: 16),
            TitleText(label: user?.username ?? 'Gost'),
            const SizedBox(height: 4),
            SubtitleText(label: user?.email ?? 'Nisi prijavljen'),
            if (user?.isAdmin ?? false) ...[
              const SizedBox(height: 8),
              const Center(
                child: Chip(
                  label: Text('Admin'),
                  backgroundColor: AppColors.card,
                  side: BorderSide(color: AppColors.gold),
                ),
              ),
            ],
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: const Icon(Icons.today, color: AppColors.primary),
                title: const Text('Današnji kviz'),
                trailing: Text(
                  quiz.hasPlayedToday
                      ? '${quiz.todayScore} / ${quiz.todayQuiz.maxScore}'
                      : 'Nije odigran',
                  style: TextStyle(
                    color: quiz.hasPlayedToday
                        ? AppColors.gold
                        : AppColors.textSecondary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            if (auth.isGuest)
              const Padding(
                padding: EdgeInsets.only(top: 8),
                child: SubtitleText(
                  label: 'Prijavi se da ti se rezultati beleže.',
                ),
              ),
            const SizedBox(height: 24),
            if (auth.isAdmin) ...[
              OutlinedButton.icon(
                onPressed: () => Navigator.pushNamed(context, AppRoutes.admin),
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text('Admin panel'),
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  foregroundColor: AppColors.gold,
                  side: const BorderSide(color: AppColors.gold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
            ElevatedButton.icon(
              onPressed: () => _leave(context),
              icon: Icon(auth.isLoggedIn ? Icons.logout : Icons.login),
              label: Text(auth.isLoggedIn ? 'Odjavi se' : 'Prijavi se'),
            ),
          ],
        ),
      ),
    );
  }
}
