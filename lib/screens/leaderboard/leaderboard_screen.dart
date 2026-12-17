import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../models/leaderboard_row.dart';
import '../../providers/auth_provider.dart';
import '../../providers/leaderboard_provider.dart';
import '../../providers/quiz_provider.dart';
import '../../widgets/leaderboard_tile.dart';
import '../../widgets/subtitle_text.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key, this.isActive = true});

  final bool isActive;

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  @override
  void didUpdateWidget(covariant LeaderboardScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive && !oldWidget.isActive) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _load();
      });
    }
  }

  Future<void> _load() {
    final quizId = context.read<QuizProvider>().todayQuiz.id;
    return context.read<LeaderboardProvider>().load(quizId);
  }

  @override
  Widget build(BuildContext context) {
    final board = context.watch<LeaderboardProvider>();
    final auth = context.watch<AuthProvider>();
    final quiz = context.read<QuizProvider>().todayQuiz;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Leaderboard'),
          bottom: const TabBar(
            indicatorColor: AppColors.primary,
            labelColor: AppColors.primary,
            unselectedLabelColor: AppColors.textSecondary,
            tabs: [
              Tab(text: 'Dnevni'),
              Tab(text: 'Global'),
            ],
          ),
        ),
        body: board.isLoading
            ? const Center(child: CircularProgressIndicator())
            : board.error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(board.error!, textAlign: TextAlign.center),
                          const SizedBox(height: 16),
                          ElevatedButton(
                            onPressed: _load,
                            child: const Text('Pokušaj ponovo'),
                          ),
                        ],
                      ),
                    ),
                  )
                : TabBarView(
                    children: [
                      _BoardList(
                        rows: board.daily,
                        myId: auth.user?.id,
                        header: 'Kviz od ${quiz.date}',
                        isGuest: auth.isGuest,
                        onRefresh: _load,
                      ),
                      _BoardList(
                        rows: board.global,
                        myId: auth.user?.id,
                        header: 'Zbir poena svih dana',
                        isGuest: auth.isGuest,
                        onRefresh: _load,
                      ),
                    ],
                  ),
      ),
    );
  }
}

class _BoardList extends StatelessWidget {
  const _BoardList({
    required this.rows,
    required this.myId,
    required this.header,
    required this.isGuest,
    required this.onRefresh,
  });

  final List<LeaderboardRow> rows;
  final String? myId;
  final String header;
  final bool isGuest;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(20),
        children: [
          SubtitleText(label: header),
          if (isGuest) ...[
            const SizedBox(height: 8),
            const SubtitleText(
              label: 'Prijavi se da bi se tvoj rezultat pojavio na listi.',
            ),
          ],
          const SizedBox(height: 16),
          if (rows.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: SubtitleText(label: 'Još nema rezultata.'),
            )
          else
            for (int i = 0; i < rows.length; i++)
              LeaderboardTile(
                rank: i + 1,
                username: rows[i].username,
                points: rows[i].points,
                isMe: rows[i].userId == myId,
              ),
        ],
      ),
    );
  }
}