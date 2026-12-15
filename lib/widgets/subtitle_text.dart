import 'package:flutter/material.dart';
import '../consts/app_colors.dart';

class SubtitleText extends StatelessWidget {
  const SubtitleText({
    super.key,
    required this.label,
    this.fontSize = 14,
    this.textAlign = TextAlign.center,
  });

  final String label;
  final double fontSize;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      textAlign: textAlign,
      style: TextStyle(fontSize: fontSize, color: AppColors.textSecondary),
    );
  }
}