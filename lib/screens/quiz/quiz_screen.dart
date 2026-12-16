import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../consts/app_colors.dart';
import '../../models/question.dart';
import '../../providers/quiz_provider.dart';
import '../../services/mock_data.dart';
import '../../widgets/pyramid_board.dart';
import '../../widgets/subtitle_text.dart';
import 'dart:async';
import '../../widgets/timer_bar.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  late final quiz = context.read<QuizProvider>().todayQuiz;
  late final List<List<String>> _correctAnswers = List.generate(
    quiz.questions.length,
    (_) => <String>[],
  );
  final List<String> _players = MockData.allPlayers;

  TextEditingController? _fieldController;
  FocusNode? _focusNode;

  int _currentIndex = 0;
  int _score = 0;
  String? _message;
  bool _messageIsError = false;
  Timer? _timer;
  int _secondsLeft = 0;
  Timer? _countdownTimer;
  int _countdown = 3;
  bool _started = false;
  Timer? _messageTimer;
  int _messageId = 0;
  bool _pauseForLevelEnd = false;
  bool _canLeave = false;

  Question get _question => quiz.questions[_currentIndex];

  @override
  void initState() {
    super.initState();
    _startCountdown();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _countdownTimer?.cancel();
    super.dispose();
  }

  void _startCountdown() {
    _secondsLeft = _question.timeLimitSeconds;
    _pauseForLevelEnd = true; // blokira unos dok traje odbrojavanje
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_countdown <= 1) {
        t.cancel();
        setState(() {
          _started = true;
          _pauseForLevelEnd = false;
        });
        _startTimer();
      } else {
        setState(() => _countdown--);
      }
    });
  }

  void _startTimer() {
    _timer?.cancel();
    _secondsLeft = _question.timeLimitSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (_pauseForLevelEnd) return;
      if (_secondsLeft <= 1) {
        setState(() => _secondsLeft = 0);
        _advanceAfterDelay(message: 'Vreme je isteklo!', ms: 1500);
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  void _showMessage(String text, {required bool isError}) {
    _messageTimer?.cancel();
    setState(() {
      _message = text;
      _messageIsError = isError;
      _messageId++;
    });
    _messageTimer = Timer(const Duration(milliseconds: 2500), () {
      if (!mounted) return;
      setState(() => _message = null);
    });
  }

  void _advanceAfterDelay({String? message, int ms = 1200}) {
    if (_pauseForLevelEnd) return;
    _pauseForLevelEnd = true;
    if (message != null) _showMessage(message, isError: true);
    Future.delayed(Duration(milliseconds: ms), _next);
  }

  void _submit(String input) {
    if (_pauseForLevelEnd) return;

    final text = input.trim().toLowerCase();
    if (text.isEmpty) return;

    String? match;
    for (final a in _question.answers) {
      if (a.toLowerCase() == text) match = a;
    }

    if (match == null) {
      _showMessage('Netačno, probaj ponovo', isError: true);
    } else if (_correctAnswers[_currentIndex].contains(match)) {
      _showMessage('Ovog igrača si već uneo', isError: true);
    } else {
      _correctAnswers[_currentIndex].add(match);
      _score += _question.pointsPerAnswer;
      _showMessage('Tačno! +${_question.pointsPerAnswer}', isError: false);
    }

    _fieldController?.clear();
    _focusNode?.requestFocus();

    if (_correctAnswers[_currentIndex].length == _question.requiredAnswers) {
      _advanceAfterDelay(ms: 1200);
    }
  }

  void _next() {
    if (!mounted) return;
    _messageTimer?.cancel();
    if (_currentIndex < quiz.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _message = null;
        _pauseForLevelEnd = false;
      });
      _startTimer();
    } else {
      _finish();
    }
  }

  Future<void> _finish() async {
    _timer?.cancel();
    _pauseForLevelEnd = true;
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
    setState(() => _canLeave = true);
    Navigator.pop(context);
  }

  Future<void> _confirmExit() async {
    final leave = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('Napustiti kviz?'),
        content: const Text(
          'Ako izađeš, kviz se računa kao odigran sa trenutnim brojem poena.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Nastavi igru'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Izađi'),
          ),
        ],
      ),
    );
    if (leave != true || !mounted) return;
    _timer?.cancel();
    context.read<QuizProvider>().finishQuiz(_score);
    setState(() => _canLeave = true);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final q = _question;
    final correctAnswersCount = _correctAnswers[_currentIndex].length;

    return PopScope(
      canPop: _canLeave || !_started,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            'Pitanje ${_currentIndex + 1} / ${quiz.questions.length}',
          ),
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
        body: Stack(
          children: [
            GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    TimerBar(
                      key: ValueKey(_currentIndex),
                      secondsLeft: _secondsLeft,
                      totalSeconds: q.timeLimitSeconds,
                    ),
                    const SizedBox(height: 16),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              q.prompt,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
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
                        return _players.where(
                          (p) => p.toLowerCase().contains(t),
                        );
                      },
                      onSelected: _submit,
                      fieldViewBuilder:
                          (context, controller, focusNode, onSubmit) {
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
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) => FadeTransition(
                          opacity: animation,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.4),
                              end: Offset.zero,
                            ).animate(animation),
                            child: child,
                          ),
                        ),
                        child: _message == null
                            ? const SizedBox.shrink(key: ValueKey('empty'))
                            : Text(
                                _message!,
                                key: ValueKey(_messageId),
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _messageIsError
                                      ? AppColors.error
                                      : AppColors.primary,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: _pauseForLevelEnd
                          ? null
                          : () => _advanceAfterDelay(
                              message: 'Pitanje preskočeno',
                              ms: 800,
                            ),
                      child: const Text(
                        'Preskoči pitanje',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (!_started)
              Positioned.fill(
                child: Container(
                  color: AppColors.background.withValues(alpha: 0.95),
                  child: Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'Spremi se!',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        AnimatedSwitcher(
                          duration: const Duration(milliseconds: 300),
                          transitionBuilder: (child, animation) =>
                              ScaleTransition(
                                scale: animation,
                                child: FadeTransition(
                                  opacity: animation,
                                  child: child,
                                ),
                              ),
                          child: Text(
                            '$_countdown',
                            key: ValueKey(_countdown),
                            style: const TextStyle(
                              fontSize: 96,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
