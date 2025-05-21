import 'package:flutter/material.dart';
import '../models/question_model.dart';
import '../services/quiz_service.dart';

class QuizPage extends StatefulWidget {
  final int level;

  const QuizPage({super.key, required this.level});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  List<Question> questions = [];
  int currentQuestionIndex = 0;
  int score = 0;
  bool answered = false;
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadQuiz();
  }

  Future<void> loadQuiz() async {
    final quiz = QuizService().getQuizByLevel(widget.level);

    if (quiz != null && quiz.questions.isNotEmpty) {
      setState(() {
        questions = quiz.questions;
        isLoading = false;
      });
    } else {
      setState(() {
        isLoading = false;
      });
      if (mounted) {
        // Show error dialog if no quiz is found
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text('Erro'),
            content: const Text('Não foi encontrado nenhum questionário para este nível.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst),
                child: const Text('Voltar'),
              ),
            ],
          ),
        );
      }
    }
  }

  void showAnswerSheet(bool isCorrect, String? explanation) {
    // Show bottom sheet with answer feedback
    showModalBottomSheet(
      context: context,
      isDismissible: false,  // Prevent dismissal by tapping outside
      enableDrag: false,     // Prevent dismissal by dragging down
      backgroundColor: isCorrect ? Colors.green.shade100 : Colors.red.shade100,  // Color based on answer correctness
      builder: (context) => Container(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Icon(
                  isCorrect ? Icons.check_circle : Icons.cancel,
                  color: isCorrect ? Colors.green : Colors.red,
                  size: 32,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isCorrect ? 'Correto!' : 'Incorreto!',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isCorrect ? Colors.green : Colors.red,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        explanation ?? 'Sem explicação disponível.',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Pontuação: $score/${questions.length}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                    if (currentQuestionIndex < questions.length - 1) {
                      setState(() {
                        currentQuestionIndex++;
                        answered = false;
                      });
                    } else {
                      bool passed = score >= QuizService().getRequiredScoreForLevel(widget.level);
                      Navigator.of(context).pop(passed);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isCorrect ? Colors.green : Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    currentQuestionIndex < questions.length - 1 ? 'Continuar' : 'Terminar',
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void checkAnswer(int selectedIndex) {
    if (answered) return;
    
    final currentQuestion = questions[currentQuestionIndex];
    final isCorrect = selectedIndex == currentQuestion.correctIndex;
    
    setState(() {
      answered = true;
      if (isCorrect) {
        score++;
      }
    });

    showAnswerSheet(isCorrect, currentQuestion.explanation);
  }

  Widget buildQuestionContent(Question question) {
    switch (question.type) {
      case 'true_false':
        return Column(
          children: [
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex ? Colors.green : Colors.red)
                        : Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        );
      case 'fill_in_the_blank':
        final parts = question.question.split('___');
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${parts[0]} ___ ${parts.length > 1 ? parts[1] : ''}',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex ? Colors.green : Colors.red)
                        : Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        );
      case 'multiple_choice':
      default:
        return Column(
          children: [
            for (int i = 0; i < question.options.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: ElevatedButton(
                  onPressed: answered ? null : () => checkAnswer(i),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: answered
                        ? (i == question.correctIndex ? Colors.green : Colors.red)
                        : Colors.blue,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    question.options[i],
                    style: const TextStyle(fontSize: 16),
                  ),
                ),
              ),
          ],
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Não há perguntas disponíveis.')),
      );
    }

    final question = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(title: Text('Questionário - Nível ${widget.level}')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Pergunta ${currentQuestionIndex + 1} de ${questions.length}',
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            Text(
              question.type != 'fill_in_the_blank' ? question.question : '',
              style: const TextStyle(fontSize: 22),
            ),
            const SizedBox(height: 20),
            buildQuestionContent(question),
          ],
        ),
      ),
    );
  }
}