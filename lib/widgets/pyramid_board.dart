import 'package:flutter/material.dart';
import '../consts/app_colors.dart';
import '../models/quiz.dart';

class PyramidBoard extends StatelessWidget {
  const PyramidBoard({
    super.key,
    required this.quiz,
    required this.correctAnswers,
    required this.currentIndex,
  });

  final Quiz quiz;
  final List<List<String>> correctAnswers; // pogodjeni igraci po pitanju
  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 6.0;
        final slotWidth = (constraints.maxWidth - spacing * 5) / 5;

        return Column(
          children: [
            for (int i = 0; i < quiz.questions.length; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 3),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (int s = 0; s < quiz.questions[i].level; s++)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: spacing / 2),
                        child: _Slot(
                          width: slotWidth,
                          name: s < correctAnswers[i].length ? correctAnswers[i][s] : null,
                          isActive: i == currentIndex,
                        ),
                      ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Slot extends StatelessWidget {
  const _Slot({required this.width, required this.name, required this.isActive});

  final double width;
  final String? name;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final filled = name != null;
    return Container(
      width: width,
      height: 44,
      alignment: Alignment.center,
      padding: const EdgeInsets.symmetric(horizontal: 2),
      decoration: BoxDecoration(
        color: filled ? AppColors.primary : AppColors.card,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: isActive && !filled ? AppColors.primary : Colors.transparent,
          width: 2,
        ),
      ),
      child: filled
          ? Text(
              name!.split(' ').last,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: AppColors.background,
                fontSize: 11,
                fontWeight: FontWeight.bold,
              ),
            )
          : Icon(
              Icons.sports_soccer,
              size: 18,
              color: isActive ? AppColors.primary : AppColors.textSecondary,
            ),
    );
  }
}