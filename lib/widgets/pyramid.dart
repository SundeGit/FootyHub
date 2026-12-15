import 'package:flutter/material.dart';
import '../consts/app_colors.dart';
import '../consts/game_rules.dart';

class PyramidPreview extends StatelessWidget {
  const PyramidPreview({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final level in GameRules.levels)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (int i = 0; i < level; i++)
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 5),
                    child: Icon(
                      Icons.sports_soccer,
                      size: 34,
                      color: AppColors.primary,
                    ),
                  ),
              ],
            ),
          ),
      ],
    );
  }
}