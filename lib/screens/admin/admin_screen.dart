import 'package:flutter/material.dart';
import '../../consts/app_colors.dart';
import '../../consts/app_routes.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  static const _quizzes = [
    ('2026-12-14', 'quiz_001'),
    ('2026-12-15', 'quiz_002'),
    ('2026-12-16', 'quiz_003'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin panel')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            ElevatedButton.icon(
              onPressed: () =>
                  Navigator.pushNamed(context, AppRoutes.adminQuizForm),
              icon: const Icon(Icons.add),
              label: const Text('Dodaj kviz'),
            ),
            const SizedBox(height: 24),
            const Text(
              'Kvizovi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            for (final q in _quizzes)
              Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: const Icon(Icons.event, color: AppColors.primary),
                  title: Text(q.$1),
                  subtitle: const Text('5 pitanja, max 100 poena'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () {
                          
                        },
                      ),
                      IconButton(
                        icon: const Icon(
                          Icons.delete_outline,
                          color: AppColors.error,
                        ),
                        onPressed: () {
                         
                        },
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: () {
                
              },
              icon: const Icon(Icons.restart_alt),
              label: const Text('Resetuj leaderboard'),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}