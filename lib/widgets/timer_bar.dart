import 'package:flutter/material.dart';
import '../consts/app_colors.dart';

class TimerBar extends StatelessWidget {
  const TimerBar({
    super.key,
    required this.secondsLeft,
    required this.totalSeconds,
  });

  final int secondsLeft;
  final int totalSeconds;

  @override
  Widget build(BuildContext context) {
    final color = secondsLeft <= 10 ? AppColors.error : AppColors.primary;

    return Row(
      children: [
        Icon(Icons.timer_outlined, size: 20, color: color),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: TweenAnimationBuilder<double>(
              duration: const Duration(seconds: 1),
              curve: Curves.linear,
              tween: Tween<double>(
                begin: secondsLeft / totalSeconds,
                end: (secondsLeft - 1) / totalSeconds,
              ),
              builder: (context, value, _) => LinearProgressIndicator(
                value: value,
                minHeight: 10,
                backgroundColor: AppColors.card,
                color: color,
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 32,
          child: Text(
            '${secondsLeft}s',
            textAlign: TextAlign.end,
            style: TextStyle(color: color, fontWeight: FontWeight.bold),
          ),
        ),
      ],
    );
  }
}