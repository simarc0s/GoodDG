import 'package:flutter/material.dart';
import '../models/quiz_model.dart';
import '../services/quiz_service.dart';

class DailyQuizPage extends StatefulWidget {
  const DailyQuizPage({super.key});

  @override
  State<DailyQuizPage> createState() => _DailyQuizPageState();
}

class _DailyQuizPageState extends State<DailyQuizPage> {
  final QuizService _quizService = QuizService();
  late Quiz? dailyQuiz;
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  bool quizCompleted = false;
  int? currentScore;

  @override
  void initState() {
    super.initState();
    dailyQuiz = _quizService.getDailyQuiz();
    _quizService.resetDailyQuizIfNeeded();
  }

  void _handleAnswer(int selectedOption) {
    if (quizCompleted) return;

    final question = dailyQuiz!.questions[currentQuestionIndex];
    bool isCorrect = selectedOption == question.correctOptionIndex;

    if (isCorrect) {
      correctAnswers++;
    }

    if (currentQuestionIndex < dailyQuiz!.questions.length - 1) {
      setState(() {
        currentQuestionIndex++;
      });
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() async {
    final score = (correctAnswers / dailyQuiz!.questions.length * 100).round();
    await _quizService.completeDailyQuiz(score);
    
    setState(() {
      quizCompleted = true;
      currentScore = score;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (dailyQuiz == null) {
      return const Scaffold(
        body: Center(
          child: Text('Erro ao carregar o quiz diário'),
        ),
      );
    }

    if (!_quizService.canTakeDailyQuiz()) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Diário')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.timer_off, size: 64, color: Colors.grey),
              const SizedBox(height: 16),
              const Text(
                'Quiz diário já completado!',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text('Volte amanhã para um novo desafio.'),
              const SizedBox(height: 24),
              Text(
                'Sua pontuação de hoje: ${currentScore ?? 0}%',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ],
          ),
        ),
      );
    }

    if (quizCompleted) {
      return Scaffold(
        appBar: AppBar(title: const Text('Quiz Diário')),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.celebration, size: 64, color: Colors.amber),
              const SizedBox(height: 16),
              const Text(
                'Parabéns!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              Text(
                'Você completou o quiz diário\nPontuação: ${currentScore ?? 0}%',
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 18),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Voltar ao Menu'),
              ),
            ],
          ),
        ),
      );
    }

    final currentQuestion = dailyQuiz!.questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz Diário'),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Questão ${currentQuestionIndex + 1}/${dailyQuiz!.questions.length}',
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  currentQuestion.text,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(
              currentQuestion.options.length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: ElevatedButton(
                  onPressed: () => _handleAnswer(index),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(16),
                    textStyle: const TextStyle(fontSize: 16),
                  ),
                  child: Text(currentQuestion.options[index]),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
} 