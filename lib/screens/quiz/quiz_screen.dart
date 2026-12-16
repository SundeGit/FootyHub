import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../models/question.dart';
import '../../providers/quiz_provider.dart';
import '../../services/mock_data.dart';
import '../../widgets/pyramid_board.dart';
import '../../widgets/subtitle_text.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final quiz = context.read<QuizProvider>().todayQuiz;
  late final List<List<String>> _correctAnswers =
      List.generate(quiz.questions.length, (_) => <String>[]);
  final List<String> _players = MockData.allPlayers;

  TextEditingController? _fieldController;
  FocusNode? _focusNode;

  int _currentIndex = 0;
  int _score = 0;
  String? _message;
  bool _messageIsError = false;

  Question get _question => quiz.questions[_currentIndex];

  void _submit(String input) {
    final text = input.trim().toLowerCase();
    if (text.isEmpty) return;

    String? match;
    for (final a in _question.answers) {
      if (a.toLowerCase() == text) match = a;
    }

    setState(() {
      if (match == null) {
        _message = 'Netačno, probaj ponovo';
        _messageIsError = true;
      } else if (_correctAnswers[_currentIndex].contains(match)) {
        _message = 'Ovog igrača si već uneo';
        _messageIsError = true;
      } else {
        _correctAnswers[_currentIndex].add(match);
        _score += _question.pointsPerAnswer;
        _message = 'Tačno! +${_question.pointsPerAnswer}';
        _messageIsError = false;
      }
    });

    _fieldController?.clear();
    _focusNode?.requestFocus();

    if (_correctAnswers[_currentIndex].length == _question.requiredAnswers) {
      Future.delayed(const Duration(milliseconds: 700), _next);
    }
  }

  void _next() {
    if (!mounted) return;
    if (_currentIndex < quiz.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _message = null;
      });
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    context.read<QuizProvider>().finishQuiz(_score);
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('Kraj kviza'),
        content: Text('Osvojio si $_score / ${quiz.maxScore} poena.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('U redu'),
          ),
        ],
      ),
    );
    if (!mounted) return;
    Navigator.pop(context); // nazad na Home (Rezultat ekran dolazi kasnije)
  }

  @override
  Widget build(BuildContext context) {
    final q = _question;
    final correctAnswersCount = _correctAnswers[_currentIndex].length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Pitanje ${_currentIndex + 1} / ${quiz.questions.length}'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '$_score pts',
                style: const TextStyle(
                  color: AppColors.gold,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        q.prompt,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      SubtitleText(
                        label:
                            'Pogođeno $correctAnswersCount / ${q.requiredAnswers}  •  ${q.pointsPerAnswer} poena po igraču',
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              PyramidBoard(
                quiz: quiz,
                correctAnswers: _correctAnswers,
                currentIndex: _currentIndex,
              ),
              const SizedBox(height: 24),
              Autocomplete<String>(
                optionsBuilder: (value) {
                  final t = value.text.trim().toLowerCase();
                  if (t.length < 2) return const Iterable<String>.empty();
                  return _players.where((p) => p.toLowerCase().contains(t));
                },
                onSelected: _submit,
                fieldViewBuilder: (context, controller, focusNode, onSubmit) {
                  _fieldController = controller;
                  _focusNode = focusNode;
                  return TextField(
                    controller: controller,
                    focusNode: focusNode,
                    textInputAction: TextInputAction.done,
                    decoration: const InputDecoration(
                      hintText: 'Ukucaj ime igrača',
                      prefixIcon: Icon(Icons.search),
                    ),
                    onSubmitted: _submit,
                  );
                },
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 24,
                child: _message == null
                    ? null
                    : Text(
                        _message!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: _messageIsError
                              ? AppColors.error
                              : AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: _next,
                child: const Text(
                  'Preskoči pitanje',
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}